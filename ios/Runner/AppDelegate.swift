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
    ViceDrop.shared.start(messenger: engineBridge.applicationRegistrar.messenger())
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
    ViceDrop.shared.start(messenger: messenger)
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
import AVKit

final class ViceAVHostView: UIView {
  override init(frame: CGRect) {
    super.init(frame: frame)
    backgroundColor = .clear; isOpaque = false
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
  private var pip: AVPictureInPictureController?   // picture-in-picture: the video keeps showing in a small window when you leave the app
  private var scrubbingNow = false
  private var ambAt = Date.distantPast
  private var ambT = -1, ambB = -1
  // average colour of the top and bottom half of the picture (the screen behind the video takes these colours)
  private func sampleAmbient(_ pb: CVPixelBuffer) {
    guard Date().timeIntervalSince(ambAt) > 0.5 else { return }
    ambAt = Date()
    CVPixelBufferLockBaseAddress(pb, .readOnly)
    defer { CVPixelBufferUnlockBaseAddress(pb, .readOnly) }
    guard let base = CVPixelBufferGetBaseAddress(pb) else { return }
    let w = CVPixelBufferGetWidth(pb), h = CVPixelBufferGetHeight(pb), bpr = CVPixelBufferGetBytesPerRow(pb)
    guard w > 16, h > 16 else { return }
    func avg(_ y0: Int, _ y1: Int) -> Int {
      var r = 0, g = 0, b = 0, n = 0
      for yi in 0..<6 {
        let y = y0 + (y1 - y0) * yi / 6
        for xi in 0..<8 {
          let x = w * xi / 8 + w / 16
          let q = base.advanced(by: y * bpr + x * 4).assumingMemoryBound(to: UInt8.self)
          b += Int(q[0]); g += Int(q[1]); r += Int(q[2]); n += 1
        }
      }
      return ((r / n) << 16) | ((g / n) << 8) | (b / n)
    }
    ambT = avg(0, h / 2); ambB = avg(h / 2, h - 1)
  }
  private var readySince: Date?
  private var notReadySince: Date?
  private var blackSince: Date?
  private var nudges = 0
  // Mid-video freeze repair: when a guest "joins" in a recording the picture can go black while the sound keeps playing;
  // a fresh in-place seek (what scrubbing does) brings the picture back.
  private var userRate: Float = 1.0
  private var vOut: AVPlayerItemVideoOutput?
  private var lastFrameAt = Date()
  private var lastNudgeAt = Date.distantPast
  private var stallNudges = 0

  // ---- two people side by side in one picture: shown one above the other (fills an upright phone screen)
  private struct SplitGeo { var l: CGFloat = 0, f: CGFloat = 0.5, r: CGFloat = 1, t: CGFloat = 0, b: CGFloat = 1, m: CGFloat = 0.003 }
  private var splitOn = false          // wanted (detected or chosen)
  private var splitShown = false       // really drawn (only on an upright screen)
  private var splitMode = "auto"       // auto / on / off (the button in the player)
  private var splitGeo = SplitGeo()
  private var splitMainRoot: CALayer?
  private var splitScrubRoot: CALayer?
  private var splitXf = CGAffineTransform.identity
  private var splitKey = ""
  private var splitEff = CGSize.zero
  private var detOut: AVPlayerItemVideoOutput?
  private var detHits = 0, detMiss = 0
  private var detLastAt = Date.distantPast
  private var detLast: SplitGeo?

  private func teardownSplit() {
    splitMainRoot?.removeFromSuperlayer(); splitScrubRoot?.removeFromSuperlayer()
    splitMainRoot = nil; splitScrubRoot = nil; splitKey = ""
    CATransaction.begin(); CATransaction.setDisableActions(true)
    mainLayer?.opacity = 1; scrubLayer?.opacity = 1
    CATransaction.commit()
  }

  private func buildSplit() {
    teardownSplit()
    guard let h = host else { return }
    func make(_ p: AVPlayer) -> CALayer {
      let root = CALayer()
      root.backgroundColor = UIColor.black.cgColor
      root.masksToBounds = true
      root.setAffineTransform(splitXf)
      for _ in 0..<2 {
        let cell = CALayer(); cell.masksToBounds = true
        let pl = AVPlayerLayer(player: p); pl.videoGravity = .resize
        cell.addSublayer(pl); root.addSublayer(cell)
      }
      root.isHidden = true
      h.layer.addSublayer(root)
      return root
    }
    if let p = main { splitMainRoot = make(p) }
    if let p = scrub { splitScrubRoot = make(p) }
    layoutSplit()
  }

  private func setSplit(_ on: Bool) {
    if on == splitOn { return }
    splitOn = on
    if on { buildSplit() } else { splitShown = false; splitEff = .zero; teardownSplit() }
  }

  private func syncSplit() {
    guard splitOn else { return }
    splitMainRoot?.isHidden = !splitShown
    if let r = splitScrubRoot {
      let hide = !splitShown || (scrubLayer?.isHidden ?? true)
      if r.isHidden != hide { r.isHidden = hide }
    }
  }

  private func layoutSplit() {
    guard splitOn, let h = host, let item = main?.currentItem else { return }
    let vs = item.presentationSize
    guard vs.width > 8, vs.height > 8 else { return }
    let W = h.bounds.width, H = h.bounds.height
    guard W > 1, H > 1 else { return }
    let g = splitGeo
    let shown = H > W * 0.95
    let hasScrub = splitScrubRoot != nil
    let key = "\(Int(W))x\(Int(H)) \(Int(vs.width))x\(Int(vs.height)) \(shown) \(hasScrub) \(g.l) \(g.f) \(g.r) \(g.t) \(g.b) \(g.m)"
    if key == splitKey { return }
    splitKey = key
    splitShown = shown
    let a0 = g.l, a1 = g.f - g.m, b0 = g.f + g.m, b1 = g.r
    let wl = a1 - a0, wr = b1 - b0
    let fh = g.b - g.t
    guard wl > 0.1, wr > 0.1, fh > 0.1 else { splitShown = false; return }
    let cwPx = max(wl, wr) * vs.width, chPx = fh * vs.height
    splitEff = CGSize(width: cwPx, height: 2 * chPx)
    let s = min(W / cwPx, H / (2 * chPx))
    let vw = vs.width * s, vh = vs.height * s
    let cellH = chPx * s
    let top = (H - 2 * cellH) / 2
    CATransaction.begin(); CATransaction.setDisableActions(true)
    for root in [splitMainRoot, splitScrubRoot] {
      guard let root = root, let cells = root.sublayers else { continue }
      root.bounds = CGRect(origin: .zero, size: h.bounds.size)
      root.position = CGPoint(x: W / 2, y: H / 2)
      let spec: [(CGFloat, CGFloat)] = [(a0, wl), (b0, wr)]
      for (i, cell) in cells.enumerated() where i < 2 {
        let (a, w) = spec[i]
        let cw = w * vs.width * s
        cell.frame = CGRect(x: (W - cw) / 2, y: top + CGFloat(i) * cellH, width: cw, height: cellH)
        if let pl = cell.sublayers?.first {
          pl.bounds = CGRect(x: 0, y: 0, width: vw, height: vh)
          pl.position = CGPoint(x: -a * vw + vw / 2, y: -g.t * vh + vh / 2)
        }
      }
    }
    mainLayer?.opacity = shown ? 0 : 1
    scrubLayer?.opacity = shown ? 0 : 1
    CATransaction.commit()
    syncSplit()
  }

  // look for a straight dark / sharp seam down the middle of the picture (two cameras next to each other)
  private func analyzeSplit(_ pb: CVPixelBuffer) -> SplitGeo? {
    CVPixelBufferLockBaseAddress(pb, .readOnly)
    defer { CVPixelBufferUnlockBaseAddress(pb, .readOnly) }
    guard let base = CVPixelBufferGetBaseAddress(pb) else { return nil }
    let w = CVPixelBufferGetWidth(pb), h = CVPixelBufferGetHeight(pb), bpr = CVPixelBufferGetBytesPerRow(pb)
    if w < 64 || h < 64 { return nil }
    let cols = min(w, 480), rows = 96
    let ptr = base.assumingMemoryBound(to: UInt8.self)
    var g = [Float](repeating: 0, count: cols * rows)
    for r in 0..<rows {
      let y = min(h - 1, (r * h) / rows + h / (rows * 2))
      for c in 0..<cols {
        let x = min(w - 1, (c * w) / cols + w / (cols * 2))
        let o = y * bpr + x * 4
        g[r * cols + c] = 0.114 * Float(ptr[o]) + 0.587 * Float(ptr[o + 1]) + 0.299 * Float(ptr[o + 2])
      }
    }
    // picture area (columns): skip plain black bars at the sides
    var cL = -1, cR = -1
    for c in 0..<cols {
      var mx: Float = 0
      for r in 0..<rows { mx = max(mx, g[r * cols + c]) }
      if mx > 40 { if cL < 0 { cL = c }; cR = c }
    }
    if cL < 0 || cR - cL < Int(Float(cols) * 0.4) { return nil }
    // the seam: longest run of rows (small gaps allowed) where column c has a sharp vertical edge or a dark gap
    func run(_ c: Int) -> (len: Int, s: Int, e: Int) {
      if c < 4 || c > cols - 5 { return (0, 0, 0) }
      var best = (len: 0, s: 0, e: 0)
      var start = -1, last = -1, gaps = 0
      func close() { if start >= 0 { let l = last - start + 1; if l > best.len { best = (l, start, last) } } }
      for r in 0..<rows {
        let o = r * cols
        let hit = abs(g[o + c + 1] - g[o + c - 1]) > 22 || min(abs(g[o + c] - g[o + c - 3]), abs(g[o + c] - g[o + c + 3])) > 22
        if hit { if start < 0 { start = r }; last = r; gaps = 0 }
        else if start >= 0 { gaps += 1; if gaps > 2 { close(); start = -1; gaps = 0 } }
      }
      close()
      return best
    }
    let minRun = max(24, rows * 3 / 10)
    let span = cR - cL + 1
    let lo = cL + Int(Float(span) * 0.3), hi = cL + Int(Float(span) * 0.7)
    var hot: [Int] = []
    var runs: [Int: (len: Int, s: Int, e: Int)] = [:]
    for c in lo...hi { let r = run(c); if r.len >= minRun { hot.append(c); runs[c] = r } }
    guard let cmin = hot.first, let cmax = hot.last, cmax - cmin <= 14, let rr = runs[hot[hot.count / 2]] else { return nil }
    if cmin - 8 > 4, run(cmin - 8).len > rr.len / 2 { return nil }
    if cmax + 8 < cols - 5, run(cmax + 8).len > rr.len / 2 { return nil }
    let rT = rr.s, rB = rr.e
    let fl = Float(cmin + cmax + 1) / 2 / Float(cols)
    let leftW = Float(cmin - cL), rightW = Float(cR - cmax)
    if leftW < 40 || rightW < 40 { return nil }
    let ratio = leftW / rightW
    if ratio < 0.6 || ratio > 1.65 { return nil }
    var geo = SplitGeo()
    geo.l = CGFloat(cL) / CGFloat(cols)
    geo.r = CGFloat(cR + 1) / CGFloat(cols)
    geo.f = CGFloat(fl)
    geo.t = CGFloat(rT) / CGFloat(rows)
    geo.b = CGFloat(rB + 1) / CGFloat(rows)
    geo.m = CGFloat(cmax - cmin + 1) / 2 / CGFloat(cols) + 0.003
    return geo
  }

  private func detectSplit(_ p: AVPlayer, _ item: AVPlayerItem) {
    if splitMode == "off" { if splitOn { setSplit(false) }; return }
    if splitMode == "on" {
      if !splitOn { splitGeo = detLast ?? SplitGeo(); setSplit(true) }
      return
    }
    guard p.rate > 0, item.status == .readyToPlay, scrubLayer?.isHidden ?? true else { return }
    if detOut == nil {
      let o = AVPlayerItemVideoOutput(pixelBufferAttributes: [kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA])
      item.add(o); detOut = o
      return
    }
    guard let out = detOut, Date().timeIntervalSince(detLastAt) > 1.2 else { return }
    guard let pb = out.copyPixelBuffer(forItemTime: item.currentTime(), itemTimeForDisplay: nil) else { return }
    detLastAt = Date()
    if let r = analyzeSplit(pb) {
      detLast = r; detMiss = 0; detHits += 1
      if detHits >= 3 && !splitOn { splitGeo = r; setSplit(true) }
    } else {
      detHits = 0; detMiss += 1
      if detMiss >= 5 && splitOn { setSplit(false) }
    }
  }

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
    if splitOn, splitMainRoot?.superlayer !== h.layer || (scrub != nil && splitScrubRoot == nil) { buildSplit() }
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
    if splitOn { layoutSplit() }
  }

  private func cm(_ t: Double) -> CMTime { CMTime(seconds: max(0, t), preferredTimescale: 600) }

  private func closeAll() {
    pip?.stopPictureInPicture(); pip = nil
    ambT = -1; ambB = -1
    main?.pause()
    scrub?.pause()
    mainLayer?.removeFromSuperlayer()
    scrubLayer?.removeFromSuperlayer()
    teardownSplit()
    splitOn = false; splitShown = false; splitMode = "auto"; splitEff = .zero
    detOut = nil; detHits = 0; detMiss = 0; detLast = nil; detLastAt = .distantPast
    main = nil; scrub = nil; mainLayer = nil; scrubLayer = nil
    vOut = nil; stallNudges = 0; lastNudgeAt = .distantPast; lastFrameAt = Date()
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
    defer { syncSplit() }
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
      if AVPictureInPictureController.isPictureInPictureSupported() {
        let c = AVPictureInPictureController(playerLayer: l)
        c?.canStartPictureInPictureAutomaticallyFromInline = true
        pip = c
      }
      let out = AVPlayerItemVideoOutput(pixelBufferAttributes: [kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA])
      p.currentItem?.add(out)
      vOut = out; lastFrameAt = Date(); stallNudges = 0; userRate = 1.0
      blackSince = nil; nudges = 0
      if let s = a["scrub"] as? String, !s.isEmpty { makeScrub(s) }
      mountLayers()
      result(true)
    case "setScrub":
      if scrub == nil, let s = a["url"] as? String { makeScrub(s) }
      result(scrub != nil)
    case "frame":
      result(true)
    case "split":
      splitMode = (a["mode"] as? String) ?? "auto"
      detHits = 0; detMiss = 0
      if let p = main, let it = p.currentItem { detectSplit(p, it) }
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
      splitXf = t
      splitMainRoot?.setAffineTransform(t)
      splitScrubRoot?.setAffineTransform(t)
      CATransaction.commit()
      result(true)
    case "volume":
      main?.volume = Float((a["v"] as? Double) ?? 1.0)
      result(true)
    case "speed":
      // the user's chosen playback speed: kept (voice pitch preserved) and used every time playback starts
      let r = Float((a["r"] as? Double) ?? 1.0)
      userRate = r
      main?.currentItem?.audioTimePitchAlgorithm = .timeDomain
      if let p = main, p.rate > 0 { p.rate = r }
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
    case "play":
      main?.play()
      if userRate != 1.0 { main?.rate = userRate }
      result(true)
    case "pause": main?.pause(); result(true)
    case "seek":
      guard let p = main else { result(false); return }
      let t = (a["t"] as? Double) ?? 0
      let fast = (a["fast"] as? Bool) ?? false
      let tol: CMTime = fast ? CMTime(seconds: 1.5, preferredTimescale: 600) : .zero
      p.seek(to: cm(t), toleranceBefore: tol, toleranceAfter: tol) { _ in result(true) }
    case "scrubBegin":
      guard let p = main else { result(false); return }
      p.pause()
      scrubbingNow = true
      if let s = scrub, let l = scrubLayer, s.currentItem?.status == .readyToPlay {
        s.seek(to: p.currentTime(), toleranceBefore: .zero, toleranceAfter: .zero) { _ in
          l.isHidden = false
          result(true)
        }
      } else { result(false) }
    case "scrubSeek":
      let t = (a["t"] as? Double) ?? 0
      if let s = scrub, s.currentItem?.status == .readyToPlay, scrubLayer?.isHidden == false {
        // while the finger moves, land on the nearest key picture (fast, smooth); the exact spot is found when you let go
        let tl = CMTime(seconds: 0.35, preferredTimescale: 600)
        s.seek(to: cm(t), toleranceBefore: tl, toleranceAfter: tl) { _ in result(true) }
      } else if let p = main {
        p.seek(to: cm(t), toleranceBefore: .positiveInfinity, toleranceAfter: .positiveInfinity) { _ in result(true) }
      } else { result(false) }
    case "scrubEnd":
      guard let p = main else { result(false); return }
      let t = (a["t"] as? Double) ?? 0
      let resume = (a["resume"] as? Bool) ?? false
      p.pause()
      p.seek(to: cm(t), toleranceBefore: .zero, toleranceAfter: .zero) { [weak self] _ in
        self?.scrubbingNow = false
        self?.scrubLayer?.isHidden = true
        if resume { p.play(); let ur = self?.userRate ?? 1.0; if ur != 1.0 { p.rate = ur } }
        result(true)
      }
    case "state":
      guard let p = main, let item = p.currentItem else { result(nil); return }
      // self-heal the picture: a stuck scrub layer, a hidden/unbound/misplaced main layer all showed up as a black video with working sound
      // the big picture is stalled for a while (server busy / buffering): stand in with the small copy so there is a picture instead of black.
      // Delays both ways, so a picture that flickers ready / not ready does not make the two pictures flip back and forth.
      if !scrubbingNow, let sl = scrubLayer, let sp = scrub {
        let nowD = Date()
        if mainLayer?.isReadyForDisplay ?? false {
          if readySince == nil { readySince = nowD }
          notReadySince = nil
          if !sl.isHidden, nowD.timeIntervalSince(readySince!) > 1.5 { sl.isHidden = true }
        } else {
          if notReadySince == nil { notReadySince = nowD }
          readySince = nil
          if item.status == .readyToPlay, sp.currentItem?.status == .readyToPlay, nowD.timeIntervalSince(notReadySince!) > 3.0 {
            if sl.isHidden { sl.isHidden = false }
            let want = p.currentTime()
            if abs(CMTimeGetSeconds(sp.currentTime()) - CMTimeGetSeconds(want)) > 1.5 {
              sp.seek(to: want, toleranceBefore: CMTime(seconds: 1, preferredTimescale: 600), toleranceAfter: CMTime(seconds: 1, preferredTimescale: 600))
            }
          }
        }
      }
      if let ml = mainLayer, let h = host, h.bounds.width > 0 {
        if ml.isHidden { ml.isHidden = false }
        if ml.opacity != 1 { ml.opacity = 1 }
        if ml.superlayer !== h.layer || ml.player !== p { ml.player = p; mountLayers() }
        else if abs(ml.bounds.width - h.bounds.width) > 1 || abs(ml.bounds.height - h.bounds.height) > 1 { layoutLayers() }
      }
      let pos = CMTimeGetSeconds(p.currentTime())
      let dur = CMTimeGetSeconds(item.duration)
      let size = item.presentationSize
      var hostInfo = "nohost"
      if let hv = host { hostInfo = String(Int(hv.bounds.width)) + "x" + String(Int(hv.bounds.height)) + " win=" + String(hv.window != nil) }
      var layerInfo = ""
      if let ml0 = mainLayer { layerInfo = String(Int(ml0.bounds.width)) + "x" + String(Int(ml0.bounds.height)) }
      // Black-picture self-heal: sound is playing but the layer never showed a frame (needed a manual skip before).
      if p.rate > 0, p.timeControlStatus == .playing, item.status == .readyToPlay, pos > 0.3, let ml = mainLayer, !ml.isReadyForDisplay || ml.superlayer == nil {
        if let t0 = blackSince {
          if Date().timeIntervalSince(t0) > 3.0 && nudges < 4 {   // gentle: every re-bind + seek makes the sound drop out
            nudges += 1; blackSince = Date()
            ml.player = nil; ml.player = p
            mountLayers()
            if nudges >= 3 { p.seek(to: p.currentTime(), toleranceBefore: .zero, toleranceAfter: .zero) }
          }
        } else { blackSince = Date() }
      } else { blackSince = nil }
      // Mid-video freeze: playing and ready, but no new picture frame for 1.5 s -> re-seek in place (max 8 tries per freeze).
      if let out = vOut, p.rate > 0, item.status == .readyToPlay, p.timeControlStatus == .playing, scrubLayer?.isHidden ?? true {
        if out.hasNewPixelBuffer(forItemTime: item.currentTime()) {
          if let pb = out.copyPixelBuffer(forItemTime: item.currentTime(), itemTimeForDisplay: nil) { sampleAmbient(pb) }
          lastFrameAt = Date(); stallNudges = 0
        } else if Date().timeIntervalSince(lastFrameAt) > 4.0 && Date().timeIntervalSince(lastNudgeAt) > 4.0 && stallNudges < 4 {
          stallNudges += 1; lastNudgeAt = Date()
          mainLayer?.player = nil; mainLayer?.player = p
          p.seek(to: p.currentTime(), toleranceBefore: .zero, toleranceAfter: .zero)
        }
      } else { lastFrameAt = Date() }
      detectSplit(p, item)
      if splitOn { layoutSplit() }
      result([
        "pos": pos.isFinite ? pos : 0,
        "dur": dur.isFinite ? dur : 0,
        "playing": p.rate > 0,
        "ready": item.status == .readyToPlay,
        "failed": item.status == .failed,
        "w": Double(size.width),
        "h": Double(size.height),
        "scrub": scrub != nil,
        "split": splitOn && splitShown,
        "ew": Double(splitEff.width),
        "eh": Double(splitEff.height),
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
        "ct": ambT,
        "cb": ambB,
      ])
    case "pip":
      if let c = pip, c.isPictureInPicturePossible { c.startPictureInPicture(); result(true) } else { result(false) }
    case "reattach":
      pip?.stopPictureInPicture()
      scrubbingNow = false
      // after the app was in the background: bind the picture layer to the player again, hide the scrub picture
      scrubLayer?.isHidden = true
      mainLayer?.player = nil
      mainLayer?.player = main
      mainLayer?.removeFromSuperlayer()
      scrubLayer?.removeFromSuperlayer()
      mountLayers()
      if splitOn { buildSplit() }
      main?.rate = 0
      if (a["play"] as? Bool) == true { main?.play(); if userRate != 1.0 { main?.rate = userRate } }
      result(true)
    case "close":
      closeAll()
      result(true)
    default:
      result(FlutterMethodNotImplemented)
    }
  }
}


/// A photo dragged in from another app and dropped anywhere on the screen goes to the chat (the whole screen takes the drop,
/// so it no longer lands in the text field). Sends the image bytes to Dart over the `vice/drop` channel.
final class ViceDrop: NSObject, UIDropInteractionDelegate {
  static let shared = ViceDrop()
  private var channel: FlutterMethodChannel?
  private var installed = Set<ObjectIdentifier>()

  private var timer: Timer?
  func start(messenger: FlutterBinaryMessenger) {
    log("start")
    timer?.invalidate()
    channel = FlutterMethodChannel(name: "vice/drop", binaryMessenger: messenger)
    timer = Timer.scheduledTimer(withTimeInterval: 2, repeats: true) { [weak self] _ in self?.install() }
  }

  private func install() {
    for scene in UIApplication.shared.connectedScenes {
      guard let ws = scene as? UIWindowScene else { continue }
      for w in ws.windows {
        guard let v = w.rootViewController?.view else { continue }
        let id = ObjectIdentifier(v)
        if installed.contains(id) { continue }
        v.addInteraction(UIDropInteraction(delegate: self))
        log("installed on \(type(of: v))")
        installed.insert(id)
      }
    }
  }

  private func log(_ m: String) {
    guard let url = URL(string: "https://vice.tailc49f8c.ts.net:8449/api/clientlog") else { return }
    var r = URLRequest(url: url); r.httpMethod = "POST"
    r.setValue("text/plain", forHTTPHeaderField: "Content-Type")
    r.httpBody = "{\"m\":\"app:drop native \(m)\",\"ua\":\"app\",\"page\":\"drop\"}".data(using: .utf8)
    URLSession.shared.dataTask(with: r).resume()
  }

  func dropInteraction(_ interaction: UIDropInteraction, canHandle session: UIDropSession) -> Bool {
    let ok = session.hasItemsConforming(toTypeIdentifiers: ["public.image"]) || session.canLoadObjects(ofClass: UIImage.self)
    log("canHandle=\(ok) types=\(session.items.flatMap { $0.itemProvider.registeredTypeIdentifiers }.prefix(6))")
    return ok
  }

  func dropInteraction(_ interaction: UIDropInteraction, sessionDidUpdate session: UIDropSession) -> UIDropProposal {
    UIDropProposal(operation: .copy)
  }

  func dropInteraction(_ interaction: UIDropInteraction, performDrop session: UIDropSession) {
    log("performDrop items=\(session.items.count)")
    for item in session.items {
      let p = item.itemProvider
      let send: (Data?) -> Void = { [weak self] data in
        guard let data = data, !data.isEmpty else { self?.log("no data"); return }
        var out = data
        if let img = UIImage(data: data), let j = img.jpegData(compressionQuality: 0.9) { out = j }
        DispatchQueue.main.async {
          self?.log("sending \(out.count) bytes, channel=\(self?.channel != nil)")
          self?.channel?.invokeMethod("dropped", arguments: ["data": FlutterStandardTypedData(bytes: out), "mime": "image/jpeg", "name": "dropped.jpg"])
        }
      }
      if p.hasItemConformingToTypeIdentifier("public.image") {
        p.loadDataRepresentation(forTypeIdentifier: "public.image") { [weak self] d, e in
          if let e = e { self?.log("load error \(e.localizedDescription)") }
          send(d)
        }
      } else if p.canLoadObject(ofClass: UIImage.self) {
        p.loadObject(ofClass: UIImage.self) { o, _ in send((o as? UIImage)?.jpegData(compressionQuality: 0.9)) }
      }
    }
  }
}
