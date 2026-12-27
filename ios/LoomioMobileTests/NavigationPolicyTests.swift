import Foundation
import XCTest
@testable import Loomio_Mobile

final class NavigationPolicyTests: XCTestCase {
    private let policy = NavigationPolicy(hostOrigin: URL(string: "https://loomio.example.org")!)

    func testAllowsConnectedOriginAtAnyPath() {
        XCTAssertEqual(policy.decision(for: URL(string: "https://loomio.example.org/d/abc")!), .allowInWebView)
    }

    func testDoesNotConfuseHostSuffixForOrigin() {
        XCTAssertEqual(policy.decision(for: URL(string: "https://loomio.example.org.evil.test")!), .openExternally)
    }

    func testOpensOtherHTTPSOriginsExternally() {
        XCTAssertEqual(policy.decision(for: URL(string: "https://example.com")!), .openExternally)
    }

    func testRejectsUnsafeSchemes() {
        for input in ["http://loomio.example.org", "javascript:alert(1)", "file:///etc/passwd"] {
            XCTAssertEqual(policy.decision(for: URL(string: input)!), .reject, input)
        }
    }

    func testPermitsExplicitAuthenticationOrigin() {
        let authOrigin = URL(string: "https://login.example.org")!
        let authPolicy = NavigationPolicy(
            hostOrigin: URL(string: "https://loomio.example.org")!,
            authenticationOrigins: [authOrigin]
        )
        XCTAssertEqual(authPolicy.decision(for: URL(string: "https://login.example.org/oauth/start")!), .allowInWebView)
    }

    func testDebugBuildAllowsFixedLocalDevelopmentOrigin() {
#if DEBUG
        let localPolicy = NavigationPolicy(hostOrigin: URL(string: "http://localhost:8080")!)
        XCTAssertEqual(
            localPolicy.decision(for: URL(string: "http://localhost:8080/dashboard")!),
            .allowInWebView
        )
        XCTAssertEqual(
            localPolicy.decision(for: URL(string: "http://localhost:3000/dashboard")!),
            .reject
        )
#endif
    }

    func testSubframePolicyAllowsHttpsAndAboutBlankAndRejectsUnsafeSchemes() {
        XCTAssertEqual(
            policy.subframeDecision(for: URL(string: "https://challenges.cloudflare.com/cdn-cgi/challenge-platform/h/b")!),
            .allowInWebView
        )
        XCTAssertEqual(policy.subframeDecision(for: URL(string: "about:blank")!), .allowInWebView)
        XCTAssertEqual(policy.subframeDecision(for: URL(string: "about:srcdoc")!), .allowInWebView)
        for input in ["http://challenges.cloudflare.com/", "javascript:alert(1)", "file:///etc/passwd"] {
            XCTAssertEqual(policy.subframeDecision(for: URL(string: input)!), .reject, input)
        }
    }
}

final class WebNavigationStateTests: XCTestCase {
    func testReturningSessionLoadsHostDashboardPreservingOriginAndPort() throws {
        let cases = [
            ("https://www.loomio.com", "https://www.loomio.com/dashboard"),
            ("https://loomio.nz", "https://loomio.nz/dashboard"),
            ("https://loomio.example.org:8443", "https://loomio.example.org:8443/dashboard")
        ]
        for (input, expected) in cases {
            let host = try ConnectedHost(input: input)
            var state = WebNavigationState()
            let plan = state.initialPlan(host: host, bootstrap: nil, destination: nil)
            XCTAssertEqual(plan.request?.url?.absoluteString, expected)
            XCTAssertEqual(plan.request?.httpMethod, "GET")
            XCTAssertFalse(plan.consumeBootstrap)
            XCTAssertFalse(plan.consumeDestination)
            XCTAssertFalse(state.isBootstrapping)
        }
#if DEBUG
        let localHost = try ConnectedHost(input: "http://localhost:8080")
        var localState = WebNavigationState()
        let localPlan = localState.initialPlan(host: localHost, bootstrap: nil, destination: nil)
        XCTAssertEqual(localPlan.request?.url?.absoluteString, "http://localhost:8080/dashboard")
#endif
    }

    func testColdStartWithDestinationLoadsDestinationDirectlyWithoutDoubleLoading() throws {
        let host = try ConnectedHost(input: "https://www.loomio.com")
        let destination = URL(string: "https://www.loomio.com/notifications")!
        var state = WebNavigationState()

        let initial = state.initialPlan(host: host, bootstrap: nil, destination: destination)
        XCTAssertEqual(initial.request?.url, destination)
        XCTAssertFalse(initial.consumeBootstrap)
        XCTAssertTrue(initial.consumeDestination)

        // SwiftUI invokes updateUIView before the async Task consumes webDestination.
        let immediateUpdate = state.updatePlan(bootstrap: nil, destination: destination, currentURL: nil)
        XCTAssertNil(immediateUpdate.request)
        XCTAssertTrue(immediateUpdate.consumeDestination)

        // Once consumed, a subsequent tap to the same destination from another page reloads it.
        let clearedUpdate = state.updatePlan(bootstrap: nil, destination: nil, currentURL: destination)
        XCTAssertNil(clearedUpdate.request)
        let laterUpdate = state.updatePlan(
            bootstrap: nil,
            destination: destination,
            currentURL: URL(string: "https://www.loomio.com/d/thread")!
        )
        XCTAssertEqual(laterUpdate.request?.url, destination)
        XCTAssertTrue(laterUpdate.consumeDestination)
    }

    func testBootstrapTakesPriorityOverDestinationUntilFinished() throws {
        let host = try ConnectedHost(input: "https://www.loomio.com")
        let bootstrap = WebSessionBootstrap(
            endpoint: URL(string: "https://www.loomio.com/mobile/web-session")!,
            ticket: "lm_ws_test_ticket"
        )
        let destination = URL(string: "https://www.loomio.com/notifications")!
        var state = WebNavigationState()

        let initial = state.initialPlan(host: host, bootstrap: bootstrap, destination: destination)
        XCTAssertEqual(initial.request?.url, bootstrap.endpoint)
        XCTAssertEqual(initial.request?.httpMethod, "POST")
        XCTAssertEqual(initial.request?.value(forHTTPHeaderField: "Content-Type"), "application/x-www-form-urlencoded")
        XCTAssertEqual(String(data: initial.request?.httpBody ?? Data(), encoding: .utf8), "ticket=lm_ws_test_ticket")
        XCTAssertTrue(initial.consumeBootstrap)
        XCTAssertTrue(initial.consumeDestination)
        XCTAssertTrue(state.isBootstrapping)

        // A newer destination arriving mid-bootstrap replaces the queued destination without cancelling the POST.
        let activityURL = URL(string: "https://www.loomio.com/d/abc")!
        let midBootstrap = state.updatePlan(bootstrap: nil, destination: activityURL, currentURL: bootstrap.endpoint)
        XCTAssertNil(midBootstrap.request)
        XCTAssertTrue(midBootstrap.consumeDestination)

        let postBootstrap = state.didFinishNavigation()
        XCTAssertEqual(postBootstrap?.url, activityURL)
        XCTAssertFalse(state.isBootstrapping)
        XCTAssertNil(state.didFinishNavigation())
    }

    func testBootstrapFailureClearsBootstrappingSoLaterDestinationCanLoad() throws {
        let host = try ConnectedHost(input: "https://www.loomio.com")
        let bootstrap = WebSessionBootstrap(
            endpoint: URL(string: "https://www.loomio.com/mobile/web-session")!,
            ticket: "lm_ws_test_ticket"
        )
        var state = WebNavigationState()
        _ = state.initialPlan(host: host, bootstrap: bootstrap, destination: nil)
        XCTAssertTrue(state.isBootstrapping)

        state.didFailNavigation(cancelled: true)
        XCTAssertTrue(state.isBootstrapping)

        state.didFailNavigation(cancelled: false)
        XCTAssertFalse(state.isBootstrapping)

        let destination = URL(string: "https://www.loomio.com/notifications")!
        let update = state.updatePlan(bootstrap: nil, destination: destination, currentURL: nil)
        XCTAssertEqual(update.request?.url, destination)
    }

    func testReconnectBootstrapLoadsInUpdatePlanWithoutDoublePosting() throws {
        let host = try ConnectedHost(input: "https://www.loomio.com")
        var state = WebNavigationState()
        _ = state.initialPlan(host: host, bootstrap: nil, destination: nil)

        let reconnectBootstrap = WebSessionBootstrap(
            endpoint: URL(string: "https://www.loomio.com/mobile/web-session")!,
            ticket: "lm_ws_reconnect_ticket"
        )
        let firstUpdate = state.updatePlan(bootstrap: reconnectBootstrap, destination: nil, currentURL: host.dashboardURL)
        XCTAssertEqual(firstUpdate.request?.url, reconnectBootstrap.endpoint)
        XCTAssertEqual(firstUpdate.request?.httpMethod, "POST")
        XCTAssertTrue(firstUpdate.consumeBootstrap)
        XCTAssertTrue(state.isBootstrapping)

        // SwiftUI re-rendering before didStartBootstrap runs must not POST the one-time ticket twice.
        let duplicateUpdate = state.updatePlan(bootstrap: reconnectBootstrap, destination: nil, currentURL: host.dashboardURL)
        XCTAssertNil(duplicateUpdate.request)
        XCTAssertTrue(duplicateUpdate.consumeBootstrap)

        let clearedUpdate = state.updatePlan(bootstrap: nil, destination: nil, currentURL: reconnectBootstrap.endpoint)
        XCTAssertNil(clearedUpdate.request)
    }

    func testWebContentTerminationReloadsSilentlyInBackgroundAndReportsCrashLoopInForeground() {
        var state = WebNavigationState()
        let start = Date(timeIntervalSince1970: 1_700_000_000)

        XCTAssertEqual(state.didTerminateWebContentProcess(isInForeground: false, now: start), .reloadSilently)
        XCTAssertEqual(state.didTerminateWebContentProcess(isInForeground: false, now: start.addingTimeInterval(5)), .reloadSilently)

        XCTAssertEqual(state.didTerminateWebContentProcess(isInForeground: true, now: start.addingTimeInterval(10)), .reloadSilently)
        XCTAssertEqual(state.didTerminateWebContentProcess(isInForeground: true, now: start.addingTimeInterval(20)), .showErrorAndReport)

        // Outside the 30-second window, a single foreground termination reloads silently again.
        XCTAssertEqual(state.didTerminateWebContentProcess(isInForeground: true, now: start.addingTimeInterval(60)), .reloadSilently)
    }
}
