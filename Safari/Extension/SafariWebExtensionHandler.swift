import SafariServices

// Required principal class. The extension doesn't use native messaging, so requests complete empty.
final class SafariWebExtensionHandler: NSObject, NSExtensionRequestHandling {
  func beginRequest(with context: NSExtensionContext) {
    context.completeRequest(returningItems: nil)
  }
}
