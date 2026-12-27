import SwiftUI
import UIKit
import WebKit

enum NativeBridgeAction: String, CaseIterable {
    case getCapabilities
    case openActivity
    case openSettings
    case requestPushAuthorization
    case sendTestPush
}

struct NativeBridgeResponse {
    let notificationAuthorization: String
    let pushRegistered: Bool

    var dictionary: [String: Any] {
        [
            "version": 1,
            "platform": "ios",
            "actions": NativeBridgeAction.allCases.map(\.rawValue),
            "notification_authorization": notificationAuthorization,
            "push_registered": pushRegistered
        ]
    }
}

private struct NativeBridgeActionKey: EnvironmentKey {
    static let defaultValue: @MainActor (NativeBridgeAction) async -> NativeBridgeResponse = { _ in
        NativeBridgeResponse(notificationAuthorization: "unknown", pushRegistered: false)
    }
}

extension EnvironmentValues {
    var nativeBridgeAction: @MainActor (NativeBridgeAction) async -> NativeBridgeResponse {
        get { self[NativeBridgeActionKey.self] }
        set { self[NativeBridgeActionKey.self] = newValue }
    }
}

struct LoomioWebView: View {
    @EnvironmentObject private var connection: HostConnection
    @Environment(\.nativeBridgeAction) private var nativeBridgeAction
    @StateObject private var state = WebViewState()
    let notificationSignal: Int

    init(notificationSignal: Int = 0) {
        self.notificationSignal = notificationSignal
    }

    var body: some View {
        let host = connection.host
        return Group {
            ZStack {
                WebContainer(
                    host: host,
                    bootstrap: connection.webSessionBootstrap,
                    destination: connection.webDestination,
                    notificationSignal: notificationSignal,
                    state: state,
                    didStartBootstrap: connection.consumeWebSessionBootstrap,
                    didStartDestination: connection.consumeWebDestination,
                    nativeBridgeAction: nativeBridgeAction
                )
                    .ignoresSafeArea(edges: .bottom)

                if let message = state.errorMessage {
                    ContentUnavailableView {
                        Label("Unable to open Loomio", systemImage: "wifi.exclamationmark")
                    } description: {
                        Text(message)
                    } actions: {
                        Button("Try Again") { state.reload() }
                            .buttonStyle(.borderedProminent)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(.background)
                }
            }
        }
    }
}

@MainActor
private final class WebViewState: ObservableObject {
    @Published var isLoading = false
    @Published var errorMessage: String?
    weak var webView: WKWebView?

    func reload() {
        errorMessage = nil
        webView?.reload()
    }

    func update(from webView: WKWebView) {
        isLoading = webView.isLoading
    }
}

struct WebNavigationPlan: Equatable {
    let request: URLRequest?
    let consumeBootstrap: Bool
    let consumeDestination: Bool
}

enum WebContentTerminationAction: Equatable {
    case reloadSilently
    case showErrorAndReport
}

struct WebNavigationState {
    private(set) var isBootstrapping = false
    private(set) var activeBootstrap: WebSessionBootstrap?
    private(set) var pendingDestination: URL?
    private(set) var activeInitialDestination: URL?
    private var lastForegroundTerminationAt: Date?
    private var recentForegroundTerminationCount = 0

    mutating func initialPlan(
        host: ConnectedHost,
        bootstrap: WebSessionBootstrap?,
        destination: URL?
    ) -> WebNavigationPlan {
        if let bootstrap {
            isBootstrapping = true
            activeBootstrap = bootstrap
            pendingDestination = destination
            activeInitialDestination = nil
            return WebNavigationPlan(
                request: Self.bootstrapRequest(for: bootstrap),
                consumeBootstrap: true,
                consumeDestination: destination != nil
            )
        }
        if let destination {
            activeInitialDestination = destination
            return WebNavigationPlan(
                request: URLRequest(url: destination),
                consumeBootstrap: false,
                consumeDestination: true
            )
        }
        activeInitialDestination = nil
        return WebNavigationPlan(
            request: URLRequest(url: host.dashboardURL),
            consumeBootstrap: false,
            consumeDestination: false
        )
    }

    mutating func updatePlan(
        bootstrap: WebSessionBootstrap?,
        destination: URL?,
        currentURL: URL?
    ) -> WebNavigationPlan {
        if let bootstrap {
            if activeBootstrap == bootstrap {
                return WebNavigationPlan(request: nil, consumeBootstrap: true, consumeDestination: false)
            }
            isBootstrapping = true
            activeBootstrap = bootstrap
            if let destination { pendingDestination = destination }
            activeInitialDestination = nil
            return WebNavigationPlan(
                request: Self.bootstrapRequest(for: bootstrap),
                consumeBootstrap: true,
                consumeDestination: destination != nil
            )
        }
        activeBootstrap = nil
        guard let destination else {
            activeInitialDestination = nil
            return WebNavigationPlan(request: nil, consumeBootstrap: false, consumeDestination: false)
        }
        if isBootstrapping {
            pendingDestination = destination
            return WebNavigationPlan(request: nil, consumeBootstrap: false, consumeDestination: true)
        }
        if activeInitialDestination == destination {
            return WebNavigationPlan(request: nil, consumeBootstrap: false, consumeDestination: true)
        }
        activeInitialDestination = nil
        if currentURL == destination {
            return WebNavigationPlan(request: nil, consumeBootstrap: false, consumeDestination: true)
        }
        return WebNavigationPlan(
            request: URLRequest(url: destination),
            consumeBootstrap: false,
            consumeDestination: true
        )
    }

    mutating func didFinishNavigation() -> URLRequest? {
        isBootstrapping = false
        activeInitialDestination = nil
        guard let destination = pendingDestination else { return nil }
        pendingDestination = nil
        return URLRequest(url: destination)
    }

    mutating func didFailNavigation(cancelled: Bool) {
        guard !cancelled else { return }
        isBootstrapping = false
        activeInitialDestination = nil
    }

    mutating func didTerminateWebContentProcess(
        isInForeground: Bool,
        now: Date = Date()
    ) -> WebContentTerminationAction {
        isBootstrapping = false
        activeInitialDestination = nil
        guard isInForeground else {
            recentForegroundTerminationCount = 0
            lastForegroundTerminationAt = nil
            return .reloadSilently
        }
        if let last = lastForegroundTerminationAt, now.timeIntervalSince(last) <= 30 {
            recentForegroundTerminationCount += 1
        } else {
            recentForegroundTerminationCount = 1
        }
        lastForegroundTerminationAt = now
        return recentForegroundTerminationCount >= 2 ? .showErrorAndReport : .reloadSilently
    }

    static func bootstrapRequest(for bootstrap: WebSessionBootstrap) -> URLRequest {
        var request = URLRequest(url: bootstrap.endpoint)
        request.httpMethod = "POST"
        var components = URLComponents()
        components.queryItems = [URLQueryItem(name: "ticket", value: bootstrap.ticket)]
        request.httpBody = components.percentEncodedQuery?.data(using: .utf8)
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        return request
    }
}

private struct WebContainer: UIViewRepresentable {
    let host: ConnectedHost
    let bootstrap: WebSessionBootstrap?
    let destination: URL?
    let notificationSignal: Int
    @ObservedObject var state: WebViewState
    let didStartBootstrap: () -> Void
    let didStartDestination: () -> Void
    let nativeBridgeAction: @MainActor (NativeBridgeAction) async -> NativeBridgeResponse

    func makeCoordinator() -> Coordinator {
        Coordinator(host: host, state: state, nativeBridgeAction: nativeBridgeAction)
    }

    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        configuration.websiteDataStore = HostDataCleaner.websiteDataStore(for: host)
        configuration.defaultWebpagePreferences.allowsContentJavaScript = true
        configuration.preferences.isElementFullscreenEnabled = true
        configuration.mediaTypesRequiringUserActionForPlayback = []

        configuration.userContentController.addScriptMessageHandler(
            context.coordinator,
            contentWorld: .page,
            name: Coordinator.bridgeName
        )
        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.navigationDelegate = context.coordinator
        webView.uiDelegate = context.coordinator
        webView.allowsBackForwardNavigationGestures = true
        webView.scrollView.contentInsetAdjustmentBehavior = .never
        webView.scrollView.keyboardDismissMode = .interactive
        let refreshControl = UIRefreshControl()
        refreshControl.addTarget(context.coordinator, action: #selector(Coordinator.refresh(_:)), for: .valueChanged)
        webView.scrollView.refreshControl = refreshControl
        webView.accessibilityCustomActions = [
            UIAccessibilityCustomAction(name: "Back", target: context.coordinator, selector: #selector(Coordinator.accessibilityGoBack)),
            UIAccessibilityCustomAction(name: "Reload", target: context.coordinator, selector: #selector(Coordinator.accessibilityReload))
        ]
        state.webView = webView
        let plan = context.coordinator.navigationState.initialPlan(
            host: host,
            bootstrap: bootstrap,
            destination: destination
        )
        if let request = plan.request {
            webView.load(request)
        }
        if plan.consumeBootstrap {
            Task { @MainActor in didStartBootstrap() }
        }
        if plan.consumeDestination {
            Task { @MainActor in didStartDestination() }
        }
        return webView
    }

    static func dismantleUIView(_ webView: WKWebView, coordinator: Coordinator) {
        webView.stopLoading()
        webView.navigationDelegate = nil
        webView.uiDelegate = nil
        webView.configuration.userContentController.removeScriptMessageHandler(
            forName: Coordinator.bridgeName,
            contentWorld: .page
        )
    }

    func updateUIView(_ webView: WKWebView, context: Context) {
        let plan = context.coordinator.navigationState.updatePlan(
            bootstrap: bootstrap,
            destination: destination,
            currentURL: webView.url
        )
        if let request = plan.request {
            webView.load(request)
        }
        if plan.consumeBootstrap {
            Task { @MainActor in didStartBootstrap() }
        }
        if plan.consumeDestination {
            Task { @MainActor in didStartDestination() }
        }

        context.coordinator.deliverNotificationSignal(notificationSignal, to: webView)
    }

    @MainActor
    final class Coordinator: NSObject, WKNavigationDelegate, WKUIDelegate, WKScriptMessageHandlerWithReply {
        static let bridgeName = "loomioNative"
        private let policy: NavigationPolicy
        private let state: WebViewState
        private let nativeBridgeAction: @MainActor (NativeBridgeAction) async -> NativeBridgeResponse
        private var lastNotificationSignal = 0
        var navigationState = WebNavigationState()

        init(
            host: ConnectedHost,
            state: WebViewState,
            nativeBridgeAction: @escaping @MainActor (NativeBridgeAction) async -> NativeBridgeResponse
        ) {
            policy = NavigationPolicy(hostOrigin: host.origin)
            self.state = state
            self.nativeBridgeAction = nativeBridgeAction
        }

        func deliverNotificationSignal(_ signal: Int, to webView: WKWebView) {
            guard signal != lastNotificationSignal else { return }
            lastNotificationSignal = signal
            webView.evaluateJavaScript("window.dispatchEvent(new CustomEvent('loomio:native-notification'))")
        }

        func userContentController(
            _ userContentController: WKUserContentController,
            didReceive message: WKScriptMessage
        ) async -> (Any?, String?) {
            guard message.name == Self.bridgeName,
                  message.frameInfo.isMainFrame,
                  let frameURL = message.frameInfo.request.url,
                  policy.decision(for: frameURL) == .allowInWebView else {
                return (nil, "Native bridge access denied")
            }
            guard let body = message.body as? [String: Any],
                  let version = body["version"] as? NSNumber,
                  version.intValue == 1,
                  let actionName = body["action"] as? String,
                  let action = NativeBridgeAction(rawValue: actionName) else {
                return (nil, "Unsupported native bridge request")
            }

            let response = await nativeBridgeAction(action)
            return (response.dictionary, nil)
        }

        func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation?) {
            state.errorMessage = nil
            state.update(from: webView)
        }

        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation?) {
            if let request = navigationState.didFinishNavigation() {
                webView.load(request)
            }
            webView.scrollView.refreshControl?.endRefreshing()
            state.errorMessage = nil
            state.update(from: webView)
        }

        func webView(_ webView: WKWebView, didFail navigation: WKNavigation?, withError error: Error) {
            handleFailure(error, webView: webView)
        }

        func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation?, withError error: Error) {
            handleFailure(error, webView: webView)
        }

        func webViewWebContentProcessDidTerminate(_ webView: WKWebView) {
            let isInForeground = UIApplication.shared.applicationState == .active
            switch navigationState.didTerminateWebContentProcess(isInForeground: isInForeground) {
            case .reloadSilently:
                CrashReporting.recordBreadcrumb(
                    category: "webview",
                    message: "WebView content process terminated (\(isInForeground ? "foreground" : "background")); reloading",
                    level: isInForeground ? .warning : .info
                )
                state.errorMessage = nil
                webView.reload()
                state.update(from: webView)
            case .showErrorAndReport:
                CrashReporting.captureNonFatal("WebView content process terminated repeatedly", category: "webview")
                state.errorMessage = "The web content process stopped unexpectedly. Reload to continue."
                state.update(from: webView)
            }
        }

        func webView(
            _ webView: WKWebView,
            decidePolicyFor navigationAction: WKNavigationAction,
            decisionHandler: @escaping @MainActor @Sendable (WKNavigationActionPolicy) -> Void
        ) {
            guard let url = navigationAction.request.url else {
                decisionHandler(.cancel)
                return
            }

            if navigationAction.targetFrame?.isMainFrame == false {
                switch policy.subframeDecision(for: url) {
                case .allowInWebView:
                    decisionHandler(.allow)
                case .openExternally, .reject:
                    decisionHandler(.cancel)
                }
                return
            }

            switch policy.decision(for: url) {
            case .allowInWebView:
                decisionHandler(.allow)
            case .openExternally:
                decisionHandler(.cancel)
                if navigationAction.navigationType == .linkActivated,
                   navigationAction.targetFrame?.isMainFrame != false {
                    UIApplication.shared.open(url)
                }
            case .reject:
                decisionHandler(.cancel)
            }
        }

        func webView(
            _ webView: WKWebView,
            createWebViewWith configuration: WKWebViewConfiguration,
            for navigationAction: WKNavigationAction,
            windowFeatures: WKWindowFeatures
        ) -> WKWebView? {
            guard navigationAction.targetFrame == nil,
                  let url = navigationAction.request.url else { return nil }
            switch policy.decision(for: url) {
            case .allowInWebView: webView.load(navigationAction.request)
            case .openExternally:
                if navigationAction.navigationType == .linkActivated {
                    UIApplication.shared.open(url)
                }
            case .reject: break
            }
            return nil
        }

        private func handleFailure(_ error: Error, webView: WKWebView) {
            webView.scrollView.refreshControl?.endRefreshing()
            let nsError = error as NSError
            let cancelled = nsError.code == NSURLErrorCancelled
            navigationState.didFailNavigation(cancelled: cancelled)
            guard !cancelled else { return }
            CrashReporting.recordBreadcrumb(
                category: "webview",
                message: "WebView navigation failed (domain=\(nsError.domain), code=\(nsError.code))",
                level: .warning
            )
            state.errorMessage = nsError.localizedDescription
            state.update(from: webView)
        }

        @objc func refresh(_ sender: UIRefreshControl) {
            guard let webView = state.webView else {
                sender.endRefreshing()
                return
            }
            state.errorMessage = nil
            webView.reload()
        }

        @objc func accessibilityGoBack() -> Bool {
            guard let webView = state.webView, webView.canGoBack else { return false }
            webView.goBack()
            return true
        }

        @objc func accessibilityReload() -> Bool {
            state.reload()
            return state.webView != nil
        }
    }
}
