import Flutter
import UIKit
import UserNotifications

// FLUTTER HOST ONLY. The Flutter app's composition root: it owns the Flutter
// engines and attaches the native feature bridges to them through
// `FlutterConduitBridgeHost`. The bridges themselves live in their own files
// and depend only on `ConduitBridgeHost`.

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate,
  ConduitBridgeHostProvider {
  private var sharedFlutterEngine: FlutterEngine?
  private weak var sharedFlutterWindowScene: UIWindowScene?
  private var didConfigureSharedFlutterEngine = false
  private var bridgeHost: FlutterConduitBridgeHost?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    ConduitBridgeRegistry.applicationDidFinishLaunching()
    // FlutterAppDelegate forwards notification callbacks to plugins only while
    // it is the notification center's delegate. Without this, a tap on a
    // Conduit notification never reached flutter_local_notifications. Set it
    // before launch finishes so a tap that cold-starts the app is delivered.
    UNUserNotificationCenter.current().delegate = self
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(
    _ engineBridge: FlutterImplicitEngineBridge
  ) {
    guard sharedFlutterEngine == nil else { return }

    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    engineBridge.pluginRegistry.registrar(forPlugin: "ViceAVPlugin")?.register(ViceAVFactory(), withId: "vice/avview")
    attachBridges(messenger: engineBridge.applicationRegistrar.messenger())
  }

  func ensureBridgeHost() -> ConduitBridgeHost? {
    guard ensureSharedFlutterEngine() != nil else { return nil }
    return bridgeHost
  }

  @discardableResult
  func ensureSharedFlutterEngine() -> FlutterEngine? {
    if let engine = sharedFlutterEngine {
      configureSharedFlutterEngineIfNeeded(engine)
      return engine
    }

    let engine = FlutterEngine(
      name: "conduit.shared",
      project: nil,
      allowHeadlessExecution: true
    )
    guard engine.run() else {
      print("AppDelegate: failed to start shared Flutter engine")
      return nil
    }

    sharedFlutterEngine = engine
    configureSharedFlutterEngineIfNeeded(engine)
    return engine
  }

  func claimSharedFlutterWindowScene(_ windowScene: UIWindowScene) -> Bool {
    if let currentScene = sharedFlutterWindowScene, currentScene !== windowScene {
      return false
    }

    sharedFlutterWindowScene = windowScene
    return true
  }

  func releaseSharedFlutterWindowScene(_ windowScene: UIWindowScene) {
    if sharedFlutterWindowScene === windowScene {
      sharedFlutterWindowScene = nil
    }
  }

  private func configureSharedFlutterEngineIfNeeded(_ engine: FlutterEngine) {
    guard !didConfigureSharedFlutterEngine else { return }

    GeneratedPluginRegistrant.register(with: engine)
    engine.registrar(forPlugin: "ViceAVPlugin")?.register(ViceAVFactory(), withId: "vice/avview")
    attachBridges(messenger: engine.binaryMessenger)
    didConfigureSharedFlutterEngine = true
  }

  private func attachBridges(messenger: FlutterBinaryMessenger) {
    let host = FlutterConduitBridgeHost(messenger: messenger)
    bridgeHost = host
    ConduitBridgeRegistry.attachAll(to: host)

    // Flutter-only bridges: two swizzle Flutter's text input view and one
    // compensates for the Flutter engine's frame pacing, so none of them is
    // part of the host-agnostic registry.
    NativePasteBridge.shared.configure(messenger: messenger)
    NativeKeyboardAttachmentBridge.shared.configure(messenger: messenger)
    DisplayBoostBridge.shared.configure(messenger: messenger)
    ViceAVBridge.shared.configure(messenger: messenger)
  }
}

extension AppDelegate: NativeSttCallKitAppDelegate {}

// MARK: - Vice native video (AVPlayer layers inside a real Flutter platform view)
// Used by the Video finder's native player. Two players: the real video, and a small "scrub copy" where every
// frame is a full picture; while scrubbing the copy is shown (instant frames), then the real video lands exactly.
// Because it is a platform view, Flutter can draw its controls on top of the picture.
import AVFoundation

final class ViceAVHostView: UIView {
  override init(frame: CGRect) {
    super.init(frame: frame)
    backgroundColor = .black
    clipsToBounds = true
    ViceAVBridge.shared.attach(host: self)
  }
  required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
  override func layoutSubviews() {
    super.layoutSubviews()
    ViceAVBridge.shared.layoutLayers()
  }
}

final class ViceAVPlatformView: NSObject, FlutterPlatformView {
  private let host = ViceAVHostView(frame: .zero)
  func view() -> UIView { host }
}

final class ViceAVFactory: NSObject, FlutterPlatformViewFactory {
  func create(withFrame frame: CGRect, viewIdentifier viewId: Int64, arguments args: Any?) -> FlutterPlatformView {
    ViceAVPlatformView()
  }
}

final class ViceAVBridge {
  static let shared = ViceAVBridge()
  private var channel: FlutterMethodChannel?
  private weak var host: UIView?
  private var main: AVPlayer?
  private var scrub: AVPlayer?
  private var mainLayer: AVPlayerLayer?
  private var scrubLayer: AVPlayerLayer?
  private var blackSince: Date?
  private var nudges = 0

  func configure(messenger: FlutterBinaryMessenger) {
    let ch = FlutterMethodChannel(name: "vice/av", binaryMessenger: messenger)
    ch.setMethodCallHandler { [weak self] call, result in self?.handle(call, result) }
    channel = ch
  }

  func attach(host: UIView) {
    self.host = host
    mountLayers()
  }

  private func mountLayers() {
    guard let h = host else { return }
    // always move the layers into the CURRENT picture view (an older, already removed view may still hold them: that was the black picture)
    if let l = mainLayer, l.superlayer !== h.layer { l.removeFromSuperlayer(); h.layer.insertSublayer(l, at: 0) }
    if let l = scrubLayer, l.superlayer !== h.layer { l.removeFromSuperlayer(); h.layer.addSublayer(l) }
    layoutLayers()
  }

  func layoutLayers() {
    guard let h = host else { return }
    CATransaction.begin(); CATransaction.setDisableActions(true)
    // bounds + position (NOT frame): setting frame on a layer that has the zoom transform shrinks it and cancels the zoom
    for l in [mainLayer, scrubLayer] {
      guard let l = l else { continue }
      l.bounds = CGRect(origin: .zero, size: h.bounds.size)
      l.position = CGPoint(x: h.bounds.midX, y: h.bounds.midY)
    }
    CATransaction.commit()
  }

  private func cm(_ t: Double) -> CMTime { CMTime(seconds: max(0, t), preferredTimescale: 600) }

  private func closeAll() {
    main?.pause()
    scrub?.pause()
    mainLayer?.removeFromSuperlayer()
    scrubLayer?.removeFromSuperlayer()
    main = nil; scrub = nil; mainLayer = nil; scrubLayer = nil
  }

  private func makeScrub(_ u: String) {
    guard let url = URL(string: u) else { return }
    let p = AVPlayer(url: url)
    p.isMuted = true
    p.automaticallyWaitsToMinimizeStalling = false
    let l = AVPlayerLayer(player: p)
    l.videoGravity = .resizeAspect
    l.isHidden = true
    scrub = p
    scrubLayer = l
    mountLayers()
  }

  private func handle(_ call: FlutterMethodCall, _ result: @escaping FlutterResult) {
    let a = call.arguments as? [String: Any] ?? [:]
    switch call.method {
    case "open":
      closeAll()
      guard let u = a["url"] as? String, let url = URL(string: u) else { result(false); return }
      try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .moviePlayback, options: [])
      try? AVAudioSession.sharedInstance().setActive(true)
      let p = AVPlayer(url: url)
      p.automaticallyWaitsToMinimizeStalling = true
      let l = AVPlayerLayer(player: p)
      l.videoGravity = .resizeAspect
      main = p; mainLayer = l
      blackSince = nil; nudges = 0
      if let s = a["scrub"] as? String, !s.isEmpty { makeScrub(s) }
      mountLayers()
      result(true)
    case "setScrub":
      if scrub == nil, let s = a["url"] as? String { makeScrub(s) }
      result(scrub != nil)
    case "frame":
      result(true)
    case "xform":
      let s = CGFloat((a["s"] as? Double) ?? 1.0)
      let tx = CGFloat((a["tx"] as? Double) ?? 0.0)
      let ty = CGFloat((a["ty"] as? Double) ?? 0.0)
      let d = (a["d"] as? Double) ?? 0.0
      CATransaction.begin()
      if d > 0 { CATransaction.setAnimationDuration(d) } else { CATransaction.setDisableActions(true) }
      let t = CGAffineTransform(translationX: tx, y: ty).scaledBy(x: s, y: s)
      mainLayer?.setAffineTransform(t)
      scrubLayer?.setAffineTransform(t)
      CATransaction.commit()
      result(true)
    case "volume":
      main?.volume = Float((a["v"] as? Double) ?? 1.0)
      result(true)
    case "rate":
      let r = Float((a["r"] as? Double) ?? 1.0)
      if let p = main, p.rate > 0 { p.rate = r }
      result(true)
    case "skim":
      // hold-to-scroll forward at a moderate speed: the real player runs fast, so the sound keeps going (sped up)
      guard let p = main else { result(false); return }
      let r = Float((a["r"] as? Double) ?? 2.0)
      p.currentItem?.audioTimePitchAlgorithm = .spectral
      scrubLayer?.isHidden = true
      if p.rate == 0 { p.play() }
      p.rate = r
      result(true)
    case "jog":
      guard let p = main else { result(false); return }
      let r = Float((a["r"] as? Double) ?? 1.0)
      if r < 0 && !(p.currentItem?.canPlayReverse ?? false) { result(false); return }
      p.currentItem?.audioTimePitchAlgorithm = .spectral
      scrubLayer?.isHidden = true
      p.rate = r
      result(true)
    case "skimStop":
      main?.pause()
      result(true)
    case "play": main?.play(); result(true)
    case "pause": main?.pause(); result(true)
    case "seek":
      guard let p = main else { result(false); return }
      let t = (a["t"] as? Double) ?? 0
      let fast = (a["fast"] as? Bool) ?? false
      let tol: CMTime = fast ? .positiveInfinity : .zero
      p.seek(to: cm(t), toleranceBefore: tol, toleranceAfter: tol) { _ in result(true) }
    case "scrubBegin":
      guard let p = main else { result(false); return }
      p.pause()
      if let s = scrub, let l = scrubLayer, s.currentItem?.status == .readyToPlay {
        s.seek(to: p.currentTime(), toleranceBefore: .zero, toleranceAfter: .zero) { _ in
          l.isHidden = false
          result(true)
        }
      } else { result(false) }
    case "scrubSeek":
      let t = (a["t"] as? Double) ?? 0
      if let s = scrub, s.currentItem?.status == .readyToPlay, scrubLayer?.isHidden == false {
        s.seek(to: cm(t), toleranceBefore: .zero, toleranceAfter: .zero) { _ in result(true) }
      } else if let p = main {
        p.seek(to: cm(t), toleranceBefore: .positiveInfinity, toleranceAfter: .positiveInfinity) { _ in result(true) }
      } else { result(false) }
    case "scrubEnd":
      guard let p = main else { result(false); return }
      let t = (a["t"] as? Double) ?? 0
      let resume = (a["resume"] as? Bool) ?? false
      p.pause()
      p.seek(to: cm(t), toleranceBefore: .zero, toleranceAfter: .zero) { [weak self] _ in
        self?.scrubLayer?.isHidden = true
        if resume { p.play() }
        result(true)
      }
    case "state":
      guard let p = main, let item = p.currentItem else { result(nil); return }
      let pos = CMTimeGetSeconds(p.currentTime())
      let dur = CMTimeGetSeconds(item.duration)
      let size = item.presentationSize
      var hostInfo = "nohost"
      if let hv = host { hostInfo = String(Int(hv.bounds.width)) + "x" + String(Int(hv.bounds.height)) + " win=" + String(hv.window != nil) }
      var layerInfo = ""
      if let ml0 = mainLayer { layerInfo = String(Int(ml0.bounds.width)) + "x" + String(Int(ml0.bounds.height)) }
      // Black-picture self-heal: sound is playing but the layer never showed a frame (needed a manual skip before).
      if p.rate > 0, item.status == .readyToPlay, pos > 0.3, let ml = mainLayer, !ml.isReadyForDisplay || ml.superlayer == nil {
        if let t0 = blackSince {
          if Date().timeIntervalSince(t0) > 0.7 && nudges < 6 {
            nudges += 1; blackSince = Date()
            ml.player = nil; ml.player = p
            mountLayers()
            p.seek(to: p.currentTime(), toleranceBefore: .zero, toleranceAfter: .zero)
          }
        } else { blackSince = Date() }
      } else { blackSince = nil }
      result([
        "pos": pos.isFinite ? pos : 0,
        "dur": dur.isFinite ? dur : 0,
        "playing": p.rate > 0,
        "ready": item.status == .readyToPlay,
        "failed": item.status == .failed,
        "w": Double(size.width),
        "h": Double(size.height),
        "scrub": scrub != nil,
        "mst": item.status.rawValue,
        "merr": item.error?.localizedDescription ?? "",
        "sst": scrub?.currentItem?.status.rawValue ?? -1,
        "serr": scrub?.currentItem?.error?.localizedDescription ?? "",
        "host": host != nil,
        "rfd": mainLayer?.isReadyForDisplay ?? false,
        "tcs": p.timeControlStatus.rawValue,
        "why": p.reasonForWaitingToPlay?.rawValue ?? "",
        "keep": item.isPlaybackLikelyToKeepUp,
        "nud": nudges,
        "lay": mainLayer?.superlayer != nil,
        "hb": hostInfo,
        "lb": layerInfo,
      ])
    case "reattach":
      // after the app was in the background: bind the picture layer to the player again, hide the scrub picture
      scrubLayer?.isHidden = true
      mainLayer?.player = nil
      mainLayer?.player = main
      mainLayer?.removeFromSuperlayer()
      scrubLayer?.removeFromSuperlayer()
      mountLayers()
      main?.rate = 0
      if (a["play"] as? Bool) == true { main?.play() }
      result(true)
    case "close":
      closeAll()
      result(true)
    default:
      result(FlutterMethodNotImplemented)
    }
  }
}
