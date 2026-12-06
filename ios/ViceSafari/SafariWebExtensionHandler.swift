import SafariServices

/// The Safari extension does all its work in JavaScript; this class only has to exist.
class SafariWebExtensionHandler: NSObject, NSExtensionRequestHandling {
    func beginRequest(with context: NSExtensionContext) {
        let response = NSExtensionItem()
        let item = context.inputItems.first as? NSExtensionItem
        response.userInfo = [SFExtensionMessageKey: ["ok": true, "echo": item?.userInfo?[SFExtensionMessageKey] ?? NSNull()]]
        context.completeRequest(returningItems: [response], completionHandler: nil)
    }
}
