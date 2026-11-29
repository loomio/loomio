import Foundation
import Sentry
import XCTest
@testable import Loomio_Mobile

final class CrashReportingTests: XCTestCase {
    func testSanitizedDSNRequiresValidHTTPSURL() {
        XCTAssertNil(CrashReportingSanitizer.sanitizedDSN(from: nil))
        XCTAssertNil(CrashReportingSanitizer.sanitizedDSN(from: ""))
        XCTAssertNil(CrashReportingSanitizer.sanitizedDSN(from: "   "))
        XCTAssertNil(CrashReportingSanitizer.sanitizedDSN(from: "http://key@bugs.loomio.com/18"))
        XCTAssertNil(CrashReportingSanitizer.sanitizedDSN(from: "not a url"))
        XCTAssertEqual(
            CrashReportingSanitizer.sanitizedDSN(from: " https://abc123@bugs.loomio.com/18 "),
            "https://abc123@bugs.loomio.com/18"
        )
    }

    func testScrubCredentialsRedactsTokensTicketsAndQueryParams() {
        let input = "POST ticket=lm_ws_abcdefghijklmnopqrstuvwxyz0123456789_-ABC Authorization: Bearer secret.jwt.value https://www.loomio.com/oauth/callback?code=abc123&state=xyz789"
        let scrubbed = CrashReportingSanitizer.scrubCredentials(in: input)
        XCTAssertFalse(scrubbed.contains("lm_ws_"))
        XCTAssertFalse(scrubbed.contains("secret.jwt.value"))
        XCTAssertFalse(scrubbed.contains("code=abc123"))
        XCTAssertFalse(scrubbed.contains("state=xyz789"))
        XCTAssertTrue(scrubbed.contains("[redacted]"))
    }

    func testSanitizeBreadcrumbRedactsSensitiveKeysAndValues() {
        let crumb = Breadcrumb(level: .info, category: "auth")
        crumb.message = "Refreshed token lm_rt_abcdefghijklmnopqrstuvwxyz0123456789_-ABC"
        crumb.data = [
            "host": "www.loomio.com",
            "refresh_token": "super-secret",
            "Authorization": "Bearer top-secret",
            "note": "https://www.loomio.com/mobile/web-session?ticket=abc"
        ]

        let sanitized = CrashReportingSanitizer.sanitize(breadcrumb: crumb)
        XCTAssertNotNil(sanitized)
        XCTAssertEqual(sanitized?.message, "Refreshed token [redacted]")
        XCTAssertEqual(sanitized?.data?["host"] as? String, "www.loomio.com")
        XCTAssertEqual(sanitized?.data?["refresh_token"] as? String, "[redacted]")
        XCTAssertEqual(sanitized?.data?["Authorization"] as? String, "[redacted]")
        XCTAssertEqual(sanitized?.data?["note"] as? String, "https://www.loomio.com/mobile/web-session?ticket=[redacted]")
    }

    func testSanitizeEventStripsRequestSecretsAndScrubsMessage() {
        let event = Event(level: .error)
        event.message = SentryMessage(formatted: "Failed with Bearer secret123")
        event.extra = ["apns_token": "deadbeef", "host": "loomio.nz"]
        let request = SentryRequest()
        request.cookies = "session=secret"
        request.headers = ["Authorization": "Bearer secret", "Accept": "application/json"]
        event.request = request

        let sanitized = CrashReportingSanitizer.sanitize(event: event)
        XCTAssertEqual(sanitized.message?.formatted, "Failed with [redacted]")
        XCTAssertEqual(sanitized.extra?["apns_token"] as? String, "[redacted]")
        XCTAssertEqual(sanitized.extra?["host"] as? String, "loomio.nz")
        XCTAssertNil(sanitized.request?.cookies)
        XCTAssertNil(sanitized.request?.headers?["Authorization"])
        XCTAssertEqual(sanitized.request?.headers?["Accept"], "application/json")
    }
}
