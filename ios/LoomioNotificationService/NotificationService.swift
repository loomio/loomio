import Foundation
import UserNotifications

final class NotificationService: UNNotificationServiceExtension {
    private let state = DeliveryState()

    override func didReceive(
        _ request: UNNotificationRequest,
        withContentHandler contentHandler: @escaping (UNNotificationContent) -> Void
    ) {
        let mutableContent = (request.content.mutableCopy() as? UNMutableNotificationContent)
            ?? UNMutableNotificationContent()
        let registrationID = request.content.userInfo["registration_id"] as? String
        state.begin(content: mutableContent, handler: contentHandler)

        let deliveryState = state
        let task = Task {
            let resolver = NotificationContentResolver()
            let resolved = await resolver.resolve(registrationIDString: registrationID)
            deliveryState.finish(with: resolved)
        }
        state.setTask(task)
    }

    override func serviceExtensionTimeWillExpire() {
        state.expire()
    }
}

private final class DeliveryState: @unchecked Sendable {
    private let lock = NSLock()
    private var content: UNMutableNotificationContent?
    private var handler: ((UNNotificationContent) -> Void)?
    private var task: Task<Void, Never>?

    func begin(content: UNMutableNotificationContent, handler: @escaping (UNNotificationContent) -> Void) {
        lock.lock()
        self.content = content
        self.handler = handler
        lock.unlock()
    }

    func setTask(_ task: Task<Void, Never>) {
        lock.lock()
        self.task = task
        lock.unlock()
    }

    func finish(with resolved: ResolvedNotificationContent?) {
        lock.lock()
        guard let handler, let content else {
            lock.unlock()
            return
        }
        self.handler = nil
        self.content = nil
        self.task = nil
        if let resolved {
            content.title = resolved.title
            content.subtitle = resolved.subtitle
            content.body = resolved.body
            if let destinationPath = resolved.destinationPath {
                var userInfo = content.userInfo
                userInfo["destination_url"] = destinationPath
                content.userInfo = userInfo
            }
        }
        lock.unlock()
        handler(content)
    }

    func expire() {
        lock.lock()
        let runningTask = task
        let handler = self.handler
        let content = self.content
        self.task = nil
        self.handler = nil
        self.content = nil
        lock.unlock()

        runningTask?.cancel()
        if let handler, let content {
            handler(content)
        }
    }
}
