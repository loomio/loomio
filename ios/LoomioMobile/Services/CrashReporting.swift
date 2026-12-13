import Foundation
import Sentry

enum CrashReporting {
    static func start(bundle: Bundle = .main) {
        let rawDSN = bundle.object(forInfoDictionaryKey: "SentryDSN") as? String
        guard let dsn = CrashReportingSanitizer.sanitizedDSN(from: rawDSN) else { return }

        SentrySDK.start { options in
            options.dsn = dsn
            options.sendDefaultPii = true
            options.attachScreenshot = false
            options.attachViewHierarchy = false
            options.tracesSampleRate = 0
            options.enableAutoPerformanceTracing = false
            options.enableNetworkTracking = false
            options.enableNetworkBreadcrumbs = false
            options.enableCaptureFailedRequests = false
            options.enableUserInteractionTracing = false
            #if DEBUG
            options.environment = "debug"
            #else
            options.environment = "production"
            #endif
            options.beforeSend = { event in
                CrashReportingSanitizer.sanitize(event: event)
            }
            options.beforeBreadcrumb = { breadcrumb in
                CrashReportingSanitizer.sanitize(breadcrumb: breadcrumb)
            }
        }
    }

    static func setActiveHost(_ host: ConnectedHost?) {
        SentrySDK.configureScope { scope in
            if let host {
                scope.setTag(value: host.displayName, key: "loomio_host")
            } else {
                scope.removeTag(key: "loomio_host")
            }
        }
    }

    static func recordBreadcrumb(category: String, message: String, level: SentryLevel = .info) {
        let crumb = Breadcrumb(level: level, category: category)
        crumb.message = CrashReportingSanitizer.scrubCredentials(in: message)
        SentrySDK.addBreadcrumb(crumb)
    }

    static func captureNonFatal(_ message: String, category: String) {
        let event = Event(level: .error)
        event.message = SentryMessage(formatted: CrashReportingSanitizer.scrubCredentials(in: message))
        event.tags = ["category": category]
        SentrySDK.capture(event: event)
    }
}

enum CrashReportingSanitizer {
    private static let sensitiveKeys: Set<String> = [
        "authorization",
        "cookie",
        "set-cookie",
        "ticket",
        "token",
        "access_token",
        "refresh_token",
        "apns_token",
        "code",
        "code_verifier",
        "password",
        "secret"
    ]

    private static let credentialPatterns: [NSRegularExpression] = [
        try! NSRegularExpression(pattern: #"\blm_(?:ws|rt|at)_[A-Za-z0-9_-]+\b"#),
        try! NSRegularExpression(pattern: #"(?i)\bBearer\s+[A-Za-z0-9._~+/=-]+"#),
        try! NSRegularExpression(pattern: #"(?i)([?&](?:ticket|token|access_token|refresh_token|code|code_verifier|state)=)[^&\s#]+"#)
    ]

    static func sanitizedDSN(from raw: String?) -> String? {
        guard let trimmed = raw?.trimmingCharacters(in: .whitespacesAndNewlines),
              !trimmed.isEmpty,
              let url = URL(string: trimmed),
              url.scheme?.lowercased() == "https",
              let host = url.host(), !host.isEmpty else {
            return nil
        }
        return trimmed
    }

    static func scrubCredentials(in text: String) -> String {
        var result = text
        for (index, regex) in credentialPatterns.enumerated() {
            let range = NSRange(result.startIndex..., in: result)
            let template = index == 2 ? "$1[redacted]" : "[redacted]"
            result = regex.stringByReplacingMatches(in: result, options: [], range: range, withTemplate: template)
        }
        return result
    }

    static func sanitize(breadcrumb: Breadcrumb) -> Breadcrumb? {
        if let message = breadcrumb.message {
            breadcrumb.message = scrubCredentials(in: message)
        }
        if let data = breadcrumb.data {
            breadcrumb.data = sanitizeDictionary(data)
        }
        return breadcrumb
    }

    static func sanitize(event: Event) -> Event {
        if let formatted = event.message?.formatted {
            event.message = SentryMessage(formatted: scrubCredentials(in: formatted))
        }
        if let extra = event.extra {
            event.extra = sanitizeDictionary(extra)
        }
        if let request = event.request {
            request.cookies = nil
            if let headers = request.headers {
                request.headers = headers.filter { !sensitiveKeys.contains($0.key.lowercased()) }
            }
            if let query = request.queryString {
                request.queryString = scrubCredentials(in: "?\(query)").trimmingCharacters(in: CharacterSet(charactersIn: "?"))
            }
        }
        return event
    }

    private static func sanitizeDictionary(_ dict: [String: Any]) -> [String: Any] {
        var cleaned: [String: Any] = [:]
        for (key, value) in dict {
            if sensitiveKeys.contains(key.lowercased()) {
                cleaned[key] = "[redacted]"
            } else if let stringValue = value as? String {
                cleaned[key] = scrubCredentials(in: stringValue)
            } else if let nested = value as? [String: Any] {
                cleaned[key] = sanitizeDictionary(nested)
            } else {
                cleaned[key] = value
            }
        }
        return cleaned
    }
}
