package org.loomio.mobile

import android.app.Application
import android.content.Context
import android.webkit.CookieManager
import android.webkit.WebStorage
import com.google.firebase.FirebaseApp
import com.google.firebase.messaging.FirebaseMessaging
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.launch
import org.loomio.mobile.model.ConnectedHost
import org.loomio.mobile.service.ConnectionStore
import org.loomio.mobile.service.CrashReporting
import org.loomio.mobile.service.EncryptedCredentialStore
import org.loomio.mobile.service.HostListStorage
import org.loomio.mobile.service.MobileAuthenticationService

class LoomioApp : Application() {
    val applicationScope = CoroutineScope(SupervisorJob() + Dispatchers.Main.immediate)
    val authService = MobileAuthenticationService()
    lateinit var connectionStore: ConnectionStore
        private set

    private val _fcmToken = MutableStateFlow<String?>(null)
    val fcmToken: StateFlow<String?> = _fcmToken.asStateFlow()

    override fun onCreate() {
        super.onCreate()
        CrashReporting.start(this)

        val prefs = getSharedPreferences("org.loomio.mobile.hosts", Context.MODE_PRIVATE)
        val storage = object : HostListStorage {
            override fun loadRaw(): String? = prefs.getString("connectedServers", null)
            override fun saveRaw(json: String) {
                prefs.edit().putString("connectedServers", json).apply()
            }
        }
        val credentialStore = EncryptedCredentialStore(this)
        connectionStore = ConnectionStore(
            storage = storage,
            authentication = authService,
            credentials = credentialStore,
            clearHostData = { host -> clearWebDataForHost(host) },
            allowLocalDebug = BuildConfig.DEBUG,
            onActiveHostChanged = { host -> CrashReporting.setActiveHost(host) }
        )

        refreshFcmTokenIfAvailable()
    }

    fun setFcmToken(token: String) {
        _fcmToken.value = token
    }

    fun refreshFcmTokenIfAvailable() {
        if (FirebaseApp.getApps(this).isEmpty()) return
        runCatching {
            FirebaseMessaging.getInstance().token.addOnSuccessListener { token ->
                if (!token.isNullOrBlank()) {
                    _fcmToken.value = token
                    applicationScope.launch {
                        connectionStore.registerPushIfPossible(token, BuildConfig.PUSH_ENVIRONMENT)
                    }
                }
            }
        }
    }

    private fun clearWebDataForHost(host: ConnectedHost) {
        runCatching {
            val cookieManager = CookieManager.getInstance()
            val existing = cookieManager.getCookie(host.origin)
            if (!existing.isNullOrBlank()) {
                existing.split(";").forEach { cookie ->
                    val name = cookie.substringBefore("=").trim()
                    if (name.isNotEmpty()) {
                        cookieManager.setCookie(host.origin, "$name=; Max-Age=0; Path=/")
                    }
                }
                cookieManager.flush()
            }
            WebStorage.getInstance().deleteOrigin(host.origin)
        }
    }
}
