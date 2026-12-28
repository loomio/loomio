package org.loomio.mobile.ui

import android.annotation.SuppressLint
import android.app.Activity
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.provider.OpenableColumns
import android.view.View
import android.view.ViewGroup
import android.webkit.MimeTypeMap
import android.webkit.RenderProcessGoneDetail
import android.webkit.ValueCallback
import android.webkit.WebChromeClient
import android.webkit.WebResourceError
import android.webkit.WebResourceRequest
import android.webkit.WebView
import android.webkit.WebViewClient
import androidx.activity.compose.BackHandler
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Button
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.unit.dp
import androidx.compose.ui.viewinterop.AndroidView
import androidx.core.content.FileProvider
import androidx.webkit.WebViewCompat
import androidx.webkit.WebViewFeature
import io.sentry.SentryLevel
import java.io.File
import java.util.UUID
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import kotlinx.serialization.Serializable
import kotlinx.serialization.encodeToString
import kotlinx.serialization.json.Json
import org.loomio.mobile.BuildConfig
import org.loomio.mobile.model.NavigationDecision
import org.loomio.mobile.model.NavigationPolicy
import org.loomio.mobile.service.CrashReporting
import org.loomio.mobile.service.HostConnectionState
import org.loomio.mobile.service.RenderProcessTerminationAction
import org.loomio.mobile.service.WebNavigationState
import org.loomio.mobile.service.WebRequest

enum class NativeBridgeAction(val wireName: String) {
    GET_CAPABILITIES("getCapabilities"),
    OPEN_ACTIVITY("openActivity"),
    OPEN_SETTINGS("openSettings"),
    REQUEST_PUSH_AUTHORIZATION("requestPushAuthorization"),
    SEND_TEST_PUSH("sendTestPush");

    companion object {
        fun fromWireName(name: String): NativeBridgeAction? = entries.firstOrNull { it.wireName == name }
    }
}

@Serializable
data class NativeBridgeReply(
    val request_id: Int,
    val version: Int = 1,
    val platform: String = "android",
    val actions: List<String> = NativeBridgeAction.entries.map { it.wireName },
    val notification_authorization: String,
    val push_registered: Boolean
)

@Serializable
private data class NativeBridgeIncoming(
    val version: Int = 0,
    val action: String = "",
    val request_id: Int = 0
)

@SuppressLint("SetJavaScriptEnabled")
@Composable
fun LoomioWebView(
    connection: HostConnectionState,
    isSelected: Boolean,
    onConsumeBootstrap: () -> Unit,
    onConsumeDestination: () -> Unit,
    onOpenExternalUrl: (String) -> Unit,
    onNativeBridgeAction: suspend (NativeBridgeAction) -> Pair<String, Boolean>,
    modifier: Modifier = Modifier
) {
    val host = connection.host
    val navState = remember(host.id) { WebNavigationState() }
    val policy = remember(host.origin) {
        NavigationPolicy(hostOrigin = host.origin, allowLocalDebug = BuildConfig.DEBUG)
    }
    val scope = rememberCoroutineScope()
    val appContext = LocalContext.current.applicationContext
    val json = remember { Json { ignoreUnknownKeys = true; encodeDefaults = true } }

    var webViewRef by remember(host.id) { mutableStateOf<WebView?>(null) }
    var errorMessage by remember(host.id) { mutableStateOf<String?>(null) }
    var lastDeliveredSignal by remember(host.id) { mutableIntStateOf(0) }
    var pendingFileCallback by remember(host.id) { mutableStateOf<ValueCallback<Array<Uri>>?>(null) }

    val fileChooserLauncher = rememberLauncherForActivityResult(
        contract = ActivityResultContracts.StartActivityForResult()
    ) { result ->
        val callback = pendingFileCallback
        pendingFileCallback = null
        if (callback == null) return@rememberLauncherForActivityResult
        val rawUris: Array<Uri>? = if (result.resultCode == Activity.RESULT_OK) {
            val data = result.data
            val clipData = data?.clipData
            if (clipData != null && clipData.itemCount > 0) {
                Array(clipData.itemCount) { idx -> clipData.getItemAt(idx).uri }
            } else {
                WebChromeClient.FileChooserParams.parseResult(result.resultCode, data)
            }
        } else {
            null
        }
        if (rawUris.isNullOrEmpty()) {
            callback.onReceiveValue(null)
            return@rememberLauncherForActivityResult
        }
        // Copy transient picker content:// URIs into our own FileProvider cache so
        // Chrome WebView's FileReader never hits NotReadableError on Android 13-15.
        scope.launch {
            val readableUris = withContext(Dispatchers.IO) {
                stagePickedUrisForWebView(appContext, rawUris)
            }
            callback.onReceiveValue(readableUris)
        }
    }

    BackHandler(enabled = isSelected && (webViewRef?.canGoBack() == true)) {
        webViewRef?.goBack()
    }

    LaunchedEffect(connection.webDestination, connection.webSessionBootstrap) {
        val wv = webViewRef ?: return@LaunchedEffect
        val plan = navState.updatePlan(
            bootstrap = connection.webSessionBootstrap,
            destination = connection.webDestination,
            currentUrl = wv.url
        )
        when (val req = plan.request) {
            is WebRequest.Get -> wv.loadUrl(req.url)
            is WebRequest.PostBootstrap -> wv.postUrl(req.endpoint, req.formBody)
            null -> Unit
        }
        if (plan.consumeBootstrap) onConsumeBootstrap()
        if (plan.consumeDestination) onConsumeDestination()
    }

    LaunchedEffect(connection.notificationSignal) {
        if (connection.notificationSignal != lastDeliveredSignal) {
            lastDeliveredSignal = connection.notificationSignal
            webViewRef?.evaluateJavascript(
                "window.dispatchEvent(new CustomEvent('loomio:native-notification'))",
                null
            )
        }
    }

    Box(modifier = modifier.fillMaxSize()) {
        AndroidView(
            modifier = Modifier.fillMaxSize(),
            update = { view ->
                view.visibility = if (isSelected) View.VISIBLE else View.GONE
            },
            factory = { context ->
                val webView = WebView(context).apply {
                    layoutParams = ViewGroup.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT,
                        ViewGroup.LayoutParams.MATCH_PARENT
                    )
                    visibility = if (isSelected) View.VISIBLE else View.GONE
                    isFocusable = true
                    isFocusableInTouchMode = true
                    overScrollMode = View.OVER_SCROLL_IF_CONTENT_SCROLLS
                    settings.javaScriptEnabled = true
                    settings.domStorageEnabled = true
                    settings.mediaPlaybackRequiresUserGesture = false
                    settings.useWideViewPort = true
                    settings.loadWithOverviewMode = true
                    settings.setSupportZoom(false)
                    settings.builtInZoomControls = false
                    settings.displayZoomControls = false

                    webChromeClient = object : WebChromeClient() {
                        override fun onShowFileChooser(
                            webView: WebView?,
                            filePathCallback: ValueCallback<Array<Uri>>?,
                            fileChooserParams: FileChooserParams?
                        ): Boolean {
                            pendingFileCallback?.onReceiveValue(null)
                            pendingFileCallback = filePathCallback
                            val intent = runCatching {
                                fileChooserParams?.createIntent()
                            }.getOrNull() ?: Intent(Intent.ACTION_GET_CONTENT).apply {
                                addCategory(Intent.CATEGORY_OPENABLE)
                                type = "*/*"
                            }
                            if (fileChooserParams?.mode == FileChooserParams.MODE_OPEN_MULTIPLE) {
                                intent.putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true)
                            }
                            return try {
                                fileChooserLauncher.launch(intent)
                                true
                            } catch (_: Exception) {
                                pendingFileCallback?.onReceiveValue(null)
                                pendingFileCallback = null
                                false
                            }
                        }
                    }

                    webViewClient = object : WebViewClient() {
                        override fun shouldOverrideUrlLoading(
                            view: WebView,
                            request: WebResourceRequest
                        ): Boolean {
                            val url = request.url.toString()
                            if (!request.isForMainFrame) {
                                return policy.subframeDecision(url) != NavigationDecision.ALLOW_IN_WEBVIEW
                            }
                            return when (policy.decision(url)) {
                                NavigationDecision.ALLOW_IN_WEBVIEW -> false
                                NavigationDecision.OPEN_EXTERNALLY -> {
                                    onOpenExternalUrl(url)
                                    true
                                }
                                NavigationDecision.REJECT -> true
                            }
                        }

                        override fun onPageFinished(view: WebView, url: String?) {
                            errorMessage = null
                            val next = navState.didFinishNavigation()
                            if (next is WebRequest.Get) {
                                view.loadUrl(next.url)
                            }
                        }

                        override fun onReceivedError(
                            view: WebView,
                            request: WebResourceRequest,
                            error: WebResourceError
                        ) {
                            if (!request.isForMainFrame) return
                            navState.didFailNavigation(cancelled = false)
                            CrashReporting.recordBreadcrumb(
                                category = "webview",
                                message = "WebView navigation failed (code=${error.errorCode})",
                                level = SentryLevel.WARNING
                            )
                            errorMessage = error.description?.toString() ?: "Unable to open Loomio."
                        }

                        override fun onRenderProcessGone(
                            view: WebView,
                            detail: RenderProcessGoneDetail
                        ): Boolean {
                            val action = navState.didTerminateRenderProcess(isInForeground = isSelected)
                            when (action) {
                                RenderProcessTerminationAction.RELOAD_SILENTLY -> {
                                    CrashReporting.recordBreadcrumb(
                                        category = "webview",
                                        message = "WebView render process gone; reloading",
                                        level = if (isSelected) SentryLevel.WARNING else SentryLevel.INFO
                                    )
                                    errorMessage = null
                                    view.reload()
                                }
                                RenderProcessTerminationAction.SHOW_ERROR_AND_REPORT -> {
                                    CrashReporting.captureNonFatal(
                                        "WebView render process terminated repeatedly",
                                        category = "webview"
                                    )
                                    errorMessage = "The web content process stopped unexpectedly. Reload to continue."
                                }
                            }
                            return true
                        }
                    }
                }

                if (WebViewFeature.isFeatureSupported(WebViewFeature.WEB_MESSAGE_LISTENER)) {
                    WebViewCompat.addWebMessageListener(
                        webView,
                        "loomioNative",
                        setOf(host.origin)
                    ) { _, message, sourceOrigin, isMainFrame, replyProxy ->
                        if (!isMainFrame || policy.decision(sourceOrigin.toString()) != NavigationDecision.ALLOW_IN_WEBVIEW) {
                            return@addWebMessageListener
                        }
                        val incoming = runCatching {
                            json.decodeFromString<NativeBridgeIncoming>(message.data.orEmpty())
                        }.getOrNull() ?: return@addWebMessageListener
                        if (incoming.version != 1) return@addWebMessageListener
                        val action = NativeBridgeAction.fromWireName(incoming.action) ?: return@addWebMessageListener

                        scope.launch {
                            val (authStatus, pushRegistered) = onNativeBridgeAction(action)
                            val reply = NativeBridgeReply(
                                request_id = incoming.request_id,
                                notification_authorization = authStatus,
                                push_registered = pushRegistered
                            )
                            if (WebViewFeature.isFeatureSupported(WebViewFeature.WEB_MESSAGE_LISTENER)) {
                                replyProxy.postMessage(json.encodeToString(reply))
                            }
                        }
                    }
                }

                webViewRef = webView

                val plan = navState.initialPlan(
                    host = host,
                    bootstrap = connection.webSessionBootstrap,
                    destination = connection.webDestination
                )
                when (val req = plan.request) {
                    is WebRequest.Get -> webView.loadUrl(req.url)
                    is WebRequest.PostBootstrap -> webView.postUrl(req.endpoint, req.formBody)
                    null -> Unit
                }
                if (plan.consumeBootstrap) onConsumeBootstrap()
                if (plan.consumeDestination) onConsumeDestination()

                webView
            }
        )

        errorMessage?.let { message ->
            Surface(modifier = Modifier.fillMaxSize()) {
                Column(
                    modifier = Modifier
                        .fillMaxSize()
                        .padding(24.dp),
                    verticalArrangement = Arrangement.Center,
                    horizontalAlignment = Alignment.CenterHorizontally
                ) {
                    Text("Unable to open Loomio", style = MaterialTheme.typography.titleLarge)
                    Spacer(Modifier.height(8.dp))
                    Text(message, style = MaterialTheme.typography.bodyMedium)
                    Spacer(Modifier.height(16.dp))
                    Button(onClick = {
                        errorMessage = null
                        webViewRef?.reload()
                    }) {
                        Text("Try Again")
                    }
                }
            }
        }
    }
}

private fun stagePickedUrisForWebView(context: Context, uris: Array<Uri>): Array<Uri> {
    val uploadsRoot = File(context.cacheDir, "uploads").apply { mkdirs() }
    val cutoffMs = System.currentTimeMillis() - 60 * 60 * 1000L
    uploadsRoot.listFiles()?.forEach { child ->
        if (child.lastModified() < cutoffMs) {
            child.deleteRecursively()
        }
    }

    val authority = "${context.packageName}.fileprovider"
    return uris.mapNotNull { sourceUri ->
        runCatching {
            val resolver = context.contentResolver
            val mimeType = resolver.getType(sourceUri)
            val rawName = resolver.query(
                sourceUri,
                arrayOf(OpenableColumns.DISPLAY_NAME),
                null,
                null,
                null
            )?.use { cursor ->
                if (cursor.moveToFirst()) {
                    val idx = cursor.getColumnIndex(OpenableColumns.DISPLAY_NAME)
                    if (idx >= 0) cursor.getString(idx) else null
                } else {
                    null
                }
            }
            val safeBase = (rawName ?: "upload")
                .substringAfterLast('/')
                .replace(Regex("[^A-Za-z0-9._-]"), "_")
                .ifBlank { "upload" }
            val ext = MimeTypeMap.getSingleton().getExtensionFromMimeType(mimeType)
            val fileName = if (!ext.isNullOrBlank() && !safeBase.contains('.')) {
                "$safeBase.$ext"
            } else {
                safeBase
            }
            val slotDir = File(uploadsRoot, UUID.randomUUID().toString()).apply { mkdirs() }
            val destFile = File(slotDir, fileName)
            resolver.openInputStream(sourceUri)?.use { input ->
                destFile.outputStream().use { output ->
                    input.copyTo(output)
                }
            } ?: return@runCatching sourceUri
            FileProvider.getUriForFile(context, authority, destFile)
        }.getOrElse { sourceUri }
    }.toTypedArray()
}
