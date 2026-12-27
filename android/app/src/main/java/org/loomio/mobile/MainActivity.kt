package org.loomio.mobile

import android.Manifest
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.result.contract.ActivityResultContracts
import androidx.browser.customtabs.CustomTabsIntent
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Surface
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import androidx.core.content.ContextCompat
import androidx.lifecycle.lifecycleScope
import kotlinx.coroutines.launch
import org.loomio.mobile.service.CrashReporting
import org.loomio.mobile.service.LoomioFirebaseMessagingService
import org.loomio.mobile.service.MobileAuthenticationService
import org.loomio.mobile.ui.AppShellScreen
import org.loomio.mobile.ui.ConnectHostScreen

class MainActivity : ComponentActivity() {
    private val notificationPermissionLauncher = registerForActivityResult(
        ActivityResultContracts.RequestPermission()
    ) { granted ->
        if (granted) {
            (application as LoomioApp).refreshFcmTokenIfAvailable()
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val app = application as LoomioApp
        handleIntent(intent, app)

        setContent {
            val uiState by app.connectionStore.uiState.collectAsState()
            val fcmToken by app.fcmToken.collectAsState()

            LaunchedEffect(uiState.connections.map { it.host.id }, fcmToken) {
                if (uiState.connections.isNotEmpty()) {
                    requestNotificationPermissionIfNeeded()
                    val token = fcmToken
                    if (!token.isNullOrBlank()) {
                        app.connectionStore.registerPushIfPossible(token, BuildConfig.PUSH_ENVIRONMENT)
                    } else {
                        app.refreshFcmTokenIfAvailable()
                    }
                }
            }

            MaterialTheme {
                Surface {
                    if (uiState.connectedHost == null) {
                        ConnectHostScreen(
                            uiState = uiState,
                            store = app.connectionStore,
                            onLaunchBrowser = ::launchCustomTab,
                            isSheet = false,
                            onDismiss = {}
                        )
                    } else {
                        AppShellScreen(
                            uiState = uiState,
                            store = app.connectionStore,
                            fcmToken = fcmToken,
                            notificationAuthorization = notificationAuthorizationStatus(),
                            onRequestPushAuthorization = {
                                requestNotificationPermissionIfNeeded()
                                app.refreshFcmTokenIfAvailable()
                            },
                            onLaunchBrowser = ::launchCustomTab,
                            onOpenExternalUrl = { url ->
                                runCatching { startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(url))) }
                            }
                        )
                    }
                }
            }
        }
    }

    override fun onResume() {
        super.onResume()
        val app = application as LoomioApp
        if (app.connectionStore.uiState.value.connections.isNotEmpty()) {
            lifecycleScope.launch {
                app.connectionStore.verifyHealthIfNeeded(
                    fcmToken = app.fcmToken.value,
                    environment = BuildConfig.PUSH_ENVIRONMENT
                )
            }
        }
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        handleIntent(intent, application as LoomioApp)
    }

    private fun handleIntent(intent: Intent?, app: LoomioApp) {
        if (intent == null) return

        val registrationId = intent.getStringExtra(LoomioFirebaseMessagingService.EXTRA_REGISTRATION_ID)
        val destinationPath = intent.getStringExtra(LoomioFirebaseMessagingService.EXTRA_DESTINATION_PATH)
        if (registrationId != null || destinationPath != null) {
            CrashReporting.recordBreadcrumb(
                category = "push",
                message = "Notification tapped (has_registration_id=${registrationId != null}, has_destination=${destinationPath != null})"
            )
            app.connectionStore.openNotification(registrationId, destinationPath)
            intent.removeExtra(LoomioFirebaseMessagingService.EXTRA_REGISTRATION_ID)
            intent.removeExtra(LoomioFirebaseMessagingService.EXTRA_DESTINATION_PATH)
            return
        }

        val data = intent.data ?: return
        val uriString = data.toString()
        when {
            data.scheme.equals(MobileAuthenticationService.CALLBACK_SCHEME, ignoreCase = true) &&
                data.path == MobileAuthenticationService.CALLBACK_PATH -> {
                app.authService.completeOAuthCallback(uriString)
            }
            data.scheme.equals("loomio", ignoreCase = true) &&
                data.host.equals("connect", ignoreCase = true) -> {
                app.connectionStore.handleIncomingUrl(uriString)
            }
        }
    }

    private fun launchCustomTab(url: String) {
        val customTabsIntent = CustomTabsIntent.Builder().build()
        customTabsIntent.launchUrl(this, Uri.parse(url))
    }

    private fun requestNotificationPermissionIfNeeded() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            val status = ContextCompat.checkSelfPermission(this, Manifest.permission.POST_NOTIFICATIONS)
            if (status != PackageManager.PERMISSION_GRANTED) {
                notificationPermissionLauncher.launch(Manifest.permission.POST_NOTIFICATIONS)
            }
        }
    }

    private fun notificationAuthorizationStatus(): String {
        return if (Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU) {
            "authorized"
        } else if (ContextCompat.checkSelfPermission(this, Manifest.permission.POST_NOTIFICATIONS) == PackageManager.PERMISSION_GRANTED) {
            "authorized"
        } else {
            "not_determined"
        }
    }
}
