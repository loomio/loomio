package org.loomio.mobile.service

import android.os.Build
import kotlinx.coroutines.CompletableDeferred
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import kotlinx.serialization.Serializable
import kotlinx.serialization.json.Json
import okhttp3.FormBody
import okhttp3.MediaType.Companion.toMediaType
import okhttp3.OkHttpClient
import okhttp3.Request
import okhttp3.RequestBody.Companion.toRequestBody
import org.loomio.mobile.BuildConfig
import org.loomio.mobile.model.ActivityPage
import org.loomio.mobile.model.AuthenticatedConnection
import org.loomio.mobile.model.ConnectedHost
import org.loomio.mobile.model.ConnectionProposal
import org.loomio.mobile.model.MobileAuthenticationException
import org.loomio.mobile.model.MobileHostConfiguration
import org.loomio.mobile.model.MobileTokenResponse
import org.loomio.mobile.model.PushRegistrationStatusResponse
import org.loomio.mobile.model.RelayAuthorizationResponse
import org.loomio.mobile.model.RelayRegistrationResponse
import org.loomio.mobile.model.StoredDeviceCredential
import org.loomio.mobile.model.WebSessionBootstrap
import org.loomio.mobile.model.WebSessionTicketResponse
import java.net.URI
import java.net.URLDecoder
import java.net.URLEncoder
import java.nio.charset.StandardCharsets
import java.security.MessageDigest
import java.security.SecureRandom
import java.util.Base64
import java.util.concurrent.TimeUnit

interface MobileAuthenticationProviding {
    suspend fun connect(
        proposal: ConnectionProposal,
        launchBrowser: (String) -> Unit
    ): AuthenticatedConnection

    suspend fun configuration(host: ConnectedHost): MobileHostConfiguration
    suspend fun refresh(host: ConnectedHost, credential: StoredDeviceCredential): MobileTokenResponse
    suspend fun pushRegistrationStatus(accessToken: String, configuration: MobileHostConfiguration): Boolean
    suspend fun registerPush(
        fcmToken: String,
        environment: String,
        accessToken: String,
        configuration: MobileHostConfiguration
    ): String

    suspend fun sendTestPush(accessToken: String, configuration: MobileHostConfiguration)
    suspend fun activity(
        accessToken: String,
        configuration: MobileHostConfiguration,
        beforeId: Int? = null,
        limit: Int? = null
    ): ActivityPage

    suspend fun markActivityViewed(
        id: Int,
        accessToken: String,
        configuration: MobileHostConfiguration
    )

    suspend fun disconnect(host: ConnectedHost, credential: StoredDeviceCredential)
}

class MobileAuthenticationService(
    private val client: OkHttpClient = defaultClient()
) : MobileAuthenticationProviding {

    private val json = Json { ignoreUnknownKeys = true }
    private val jsonMediaType = "application/json; charset=utf-8".toMediaType()
    private val random = SecureRandom()

    @Volatile
    private var pendingCallback: CompletableDeferred<String>? = null

    fun completeOAuthCallback(callbackUri: String) {
        pendingCallback?.complete(callbackUri)
    }

    fun cancelPendingOAuth() {
        pendingCallback?.completeExceptionally(MobileAuthenticationException.Cancelled())
    }

    override suspend fun connect(
        proposal: ConnectionProposal,
        launchBrowser: (String) -> Unit
    ): AuthenticatedConnection {
        val config = fetchConfiguration(proposal)
        val verifier = randomBase64Url(32)
        val state = randomBase64Url(32)
        val challenge = sha256Base64Url(verifier)

        val authUrl = buildString {
            append(config.authorizationEndpoint)
            append("?response_type=code")
            append("&client_id=").append(urlEncode(CLIENT_ID))
            append("&redirect_uri=").append(urlEncode(REDIRECT_URI))
            append("&code_challenge=").append(urlEncode(challenge))
            append("&code_challenge_method=S256")
            append("&state=").append(urlEncode(state))
        }

        val deferred = CompletableDeferred<String>()
        pendingCallback = deferred
        try {
            launchBrowser(authUrl)
            val callbackUrl = deferred.await()
            val code = validateCallback(callbackUrl, state)
            val token = exchangeCode(code, verifier, config)
            validateTokenResponse(token)
            val ticket = createWebSessionTicket(token.accessToken, config)
            if (ticket.ticket.isEmpty() ||
                ticket.ticket.toByteArray().size > 4_096 ||
                ticket.ticket.any { it.isWhitespace() } ||
                ticket.expiresIn !in 1..60
            ) {
                throw MobileAuthenticationException.InvalidResponse()
            }
            val host = ConnectedHost.fromInput(config.issuer, allowLocalDebug = BuildConfig.DEBUG)
            return AuthenticatedConnection(
                host = host,
                token = token,
                bootstrap = WebSessionBootstrap(
                    endpoint = config.webSessionBootstrapEndpoint,
                    ticket = ticket.ticket
                ),
                configuration = config
            )
        } finally {
            if (pendingCallback === deferred) {
                pendingCallback = null
            }
        }
    }

    override suspend fun configuration(host: ConnectedHost): MobileHostConfiguration {
        val proposal = ConnectionProposal("${host.origin}/api/v1/mobile/config")
        return fetchConfiguration(proposal)
    }

    override suspend fun refresh(
        host: ConnectedHost,
        credential: StoredDeviceCredential
    ): MobileTokenResponse = withContext(Dispatchers.IO) {
        val body = FormBody.Builder()
            .add("grant_type", "refresh_token")
            .add("client_id", CLIENT_ID)
            .add("refresh_token", credential.refreshToken)
            .build()
        val request = Request.Builder()
            .url("${host.origin}/api/v1/mobile/token")
            .post(body)
            .header("Accept", "application/json")
            .build()
        val token: MobileTokenResponse = executeJson(request, isTokenRefresh = true)
        validateTokenResponse(token)
        token
    }

    override suspend fun pushRegistrationStatus(
        accessToken: String,
        configuration: MobileHostConfiguration
    ): Boolean = withContext(Dispatchers.IO) {
        val request = Request.Builder()
            .url(configuration.pushRegistrationEndpoint)
            .get()
            .header("Authorization", "Bearer $accessToken")
            .header("Accept", "application/json")
            .build()
        executeJson<PushRegistrationStatusResponse>(request).registered
    }

    override suspend fun registerPush(
        fcmToken: String,
        environment: String,
        accessToken: String,
        configuration: MobileHostConfiguration
    ): String = withContext(Dispatchers.IO) {
        val authRequest = Request.Builder()
            .url(configuration.relayAuthorizationEndpoint)
            .post("{}".toRequestBody(jsonMediaType))
            .header("Authorization", "Bearer $accessToken")
            .header("Accept", "application/json")
            .build()
        val authResponse: RelayAuthorizationResponse = executeJson(authRequest)
        validateRelayAuthorization(authResponse)

        val payload = """{"host_origin":${jsonString(configuration.issuer)},"authorization":${jsonString(authResponse.authorization)},"platform":"android","fcm_token":${jsonString(fcmToken)},"environment":${jsonString(environment)}}"""
        val relayRequest = Request.Builder()
            .url(authResponse.relayRegistrationEndpoint)
            .post(payload.toRequestBody(jsonMediaType))
            .header("Accept", "application/json")
            .build()
        val registration: RelayRegistrationResponse = executeJson(relayRequest)
        registration.registrationId
    }

    override suspend fun sendTestPush(
        accessToken: String,
        configuration: MobileHostConfiguration
    ) = withContext(Dispatchers.IO) {
        val request = Request.Builder()
            .url("${configuration.pushRegistrationEndpoint.trimEnd('/')}/test")
            .post("{}".toRequestBody(jsonMediaType))
            .header("Authorization", "Bearer $accessToken")
            .header("Accept", "application/json")
            .build()
        client.newCall(request).execute().use { response ->
            val bytes = response.body?.bytes() ?: ByteArray(0)
            if (bytes.size > MAX_RESPONSE_BYTES) {
                throw MobileAuthenticationException.InvalidResponse()
            }
            if (response.code == 202) return@use
            val text = bytes.toString(StandardCharsets.UTF_8)
            val serverError = runCatching { json.decodeFromString<ServerError>(text) }.getOrNull()
            if (response.code == 400 && serverError?.error == "invalid_request") {
                throw MobileAuthenticationException.MissingPushRegistration()
            }
            throw classifyServerError(serverError, response.code, isTokenRefresh = false)
        }
    }

    override suspend fun activity(
        accessToken: String,
        configuration: MobileHostConfiguration,
        beforeId: Int?,
        limit: Int?
    ): ActivityPage = withContext(Dispatchers.IO) {
        val params = buildList {
            if (beforeId != null) add("before_id=$beforeId")
            if (limit != null) add("limit=$limit")
        }
        val url = if (params.isEmpty()) {
            configuration.activityEndpoint
        } else {
            "${configuration.activityEndpoint}?${params.joinToString("&")}"
        }
        val request = Request.Builder()
            .url(url)
            .get()
            .header("Authorization", "Bearer $accessToken")
            .header("Accept", "application/json")
            .build()
        executeJson(request)
    }

    override suspend fun markActivityViewed(
        id: Int,
        accessToken: String,
        configuration: MobileHostConfiguration
    ) = withContext(Dispatchers.IO) {
        val request = Request.Builder()
            .url("${configuration.activityEndpoint.trimEnd('/')}/$id")
            .patch("{}".toRequestBody(jsonMediaType))
            .header("Authorization", "Bearer $accessToken")
            .header("Accept", "application/json")
            .build()
        client.newCall(request).execute().use { response ->
            val bytes = response.body?.bytes() ?: ByteArray(0)
            if (bytes.size > MAX_RESPONSE_BYTES) {
                throw MobileAuthenticationException.InvalidResponse()
            }
            if (response.code !in 200..299) {
                val text = bytes.toString(StandardCharsets.UTF_8)
                val serverError = runCatching { json.decodeFromString<ServerError>(text) }.getOrNull()
                throw classifyServerError(serverError, response.code, isTokenRefresh = false)
            }
        }
    }

    override suspend fun disconnect(host: ConnectedHost, credential: StoredDeviceCredential) =
        withContext(Dispatchers.IO) {
            val cached = credential.validAccessToken()
            if (cached != null) {
                try {
                    deleteDevice(host, cached)
                    return@withContext
                } catch (_: MobileAuthenticationException.TokenExpired) {
                    // Fall back to refreshing if the cached access token was rejected.
                }
            }
            val token = refresh(host, credential)
            deleteDevice(host, token.accessToken)
        }

    private fun deleteDevice(host: ConnectedHost, accessToken: String) {
        val request = Request.Builder()
            .url("${host.origin}/api/v1/mobile/device")
            .delete()
            .header("Authorization", "Bearer $accessToken")
            .header("Accept", "application/json")
            .build()
        client.newCall(request).execute().use { response ->
            val bytes = response.body?.bytes() ?: ByteArray(0)
            if (bytes.size > MAX_RESPONSE_BYTES) {
                throw MobileAuthenticationException.InvalidResponse()
            }
            if (response.code !in 200..299) {
                val text = bytes.toString(StandardCharsets.UTF_8)
                val serverError = runCatching { json.decodeFromString<ServerError>(text) }.getOrNull()
                throw classifyServerError(serverError, response.code, isTokenRefresh = false)
            }
        }
    }

    private suspend fun fetchConfiguration(proposal: ConnectionProposal): MobileHostConfiguration =
        withContext(Dispatchers.IO) {
            val request = Request.Builder()
                .url(proposal.configUrl)
                .get()
                .header("Accept", "application/json")
                .header("Cache-Control", "no-cache")
                .build()
            client.newCall(request).execute().use { response ->
                val bytes = response.body?.bytes() ?: ByteArray(0)
                val contentType = response.header("Content-Type").orEmpty().lowercase()
                if (bytes.size > MAX_RESPONSE_BYTES || response.code != 200 || !contentType.startsWith("application/json")) {
                    throw MobileAuthenticationException.UnsupportedHost()
                }
                val config = json.decodeFromString<MobileHostConfiguration>(bytes.toString(StandardCharsets.UTF_8))
                config.validate(proposal)
                config
            }
        }

    private suspend fun exchangeCode(
        code: String,
        verifier: String,
        configuration: MobileHostConfiguration
    ): MobileTokenResponse = withContext(Dispatchers.IO) {
        val deviceName = "${Build.MANUFACTURER} ${Build.MODEL}".trim().ifEmpty { "Android" }
        val body = FormBody.Builder()
            .add("grant_type", "authorization_code")
            .add("client_id", CLIENT_ID)
            .add("redirect_uri", REDIRECT_URI)
            .add("code", code)
            .add("code_verifier", verifier)
            .add("device_name", deviceName)
            .build()
        val request = Request.Builder()
            .url(configuration.tokenEndpoint)
            .post(body)
            .header("Accept", "application/json")
            .build()
        executeJson(request)
    }

    private suspend fun createWebSessionTicket(
        accessToken: String,
        configuration: MobileHostConfiguration
    ): WebSessionTicketResponse = withContext(Dispatchers.IO) {
        val request = Request.Builder()
            .url(configuration.webSessionTicketEndpoint)
            .post("{}".toRequestBody(jsonMediaType))
            .header("Authorization", "Bearer $accessToken")
            .header("Accept", "application/json")
            .build()
        executeJson(request)
    }

    private inline fun <reified T> executeJson(request: Request, isTokenRefresh: Boolean = false): T {
        client.newCall(request).execute().use { response ->
            val bytes = response.body?.bytes() ?: ByteArray(0)
            if (bytes.size > MAX_RESPONSE_BYTES) {
                throw MobileAuthenticationException.InvalidResponse()
            }
            val text = bytes.toString(StandardCharsets.UTF_8)
            if (response.code !in 200..299) {
                val serverError = runCatching { json.decodeFromString<ServerError>(text) }.getOrNull()
                throw classifyServerError(serverError, response.code, isTokenRefresh = isTokenRefresh)
            }
            return json.decodeFromString(text)
        }
    }

    private fun classifyServerError(
        serverError: ServerError?,
        statusCode: Int,
        isTokenRefresh: Boolean
    ): MobileAuthenticationException {
        val message = serverError?.errorDescription ?: "The Loomio host rejected the authentication request."
        val code = serverError?.error
        if (statusCode == 401) {
            if (isTokenRefresh || code == "invalid_grant" || code == "device_revoked" || code == "invalid_client") {
                return MobileAuthenticationException.ReauthenticationRequired(message)
            }
            if (code == "invalid_token") {
                return MobileAuthenticationException.TokenExpired()
            }
        }
        return MobileAuthenticationException.Server(message)
    }

    private fun validateTokenResponse(token: MobileTokenResponse) {
        if (!token.tokenType.equals("Bearer", ignoreCase = true) ||
            token.accessToken.isEmpty() ||
            token.accessToken.toByteArray().size > 4_096 ||
            token.accessToken.any { it.isWhitespace() } ||
            token.refreshToken.isEmpty() ||
            token.refreshToken.toByteArray().size > 4_096 ||
            token.expiresIn <= 0 ||
            token.refreshTokenExpiresIn <= 0
        ) {
            throw MobileAuthenticationException.InvalidResponse()
        }
    }

    private fun validateRelayAuthorization(response: RelayAuthorizationResponse) {
        val uri = runCatching { URI(response.relayRegistrationEndpoint) }.getOrNull()
            ?: throw MobileAuthenticationException.InvalidResponse()
        if (response.expiresIn !in 1..60 ||
            !RELAY_AUTH_REGEX.matches(response.authorization) ||
            !uri.scheme.equals("https", ignoreCase = true) ||
            uri.host.isNullOrBlank() ||
            uri.rawUserInfo != null ||
            uri.rawPath != "/v1/registrations" ||
            uri.rawQuery != null ||
            uri.rawFragment != null
        ) {
            throw MobileAuthenticationException.InvalidResponse()
        }
    }

    private fun randomBase64Url(byteCount: Int): String {
        val bytes = ByteArray(byteCount)
        random.nextBytes(bytes)
        return Base64.getUrlEncoder().withoutPadding().encodeToString(bytes)
    }

    private fun sha256Base64Url(input: String): String {
        val digest = MessageDigest.getInstance("SHA-256").digest(input.toByteArray(StandardCharsets.UTF_8))
        return Base64.getUrlEncoder().withoutPadding().encodeToString(digest)
    }

    private fun urlEncode(value: String): String = URLEncoder.encode(value, StandardCharsets.UTF_8.name())

    private fun jsonString(value: String): String = json.encodeToString(kotlinx.serialization.serializer<String>(), value)

    @Serializable
    private data class ServerError(
        val error: String,
        @kotlinx.serialization.SerialName("error_description") val errorDescription: String? = null
    )

    companion object {
        const val CLIENT_ID = "org.loomio.mobile.android"
        const val CALLBACK_SCHEME = "org.loomio.mobile"
        const val CALLBACK_PATH = "/oauth/callback"
        const val REDIRECT_URI = "$CALLBACK_SCHEME:$CALLBACK_PATH"
        private const val MAX_RESPONSE_BYTES = 65_536
        private val RELAY_AUTH_REGEX = Regex("""^lm_ra_[A-Za-z0-9_-]{43}$""")

        fun defaultClient(): OkHttpClient = OkHttpClient.Builder()
            .followRedirects(false)
            .followSslRedirects(false)
            .connectTimeout(15, TimeUnit.SECONDS)
            .readTimeout(20, TimeUnit.SECONDS)
            .writeTimeout(20, TimeUnit.SECONDS)
            .build()

        fun validateCallback(callbackUrl: String, expectedState: String): String {
            val uri = runCatching { URI(callbackUrl) }.getOrNull()
                ?: throw MobileAuthenticationException.InvalidCallback()
            if (!uri.scheme.equals(CALLBACK_SCHEME, ignoreCase = true) ||
                uri.host != null ||
                uri.rawPath != CALLBACK_PATH ||
                uri.rawFragment != null
            ) {
                throw MobileAuthenticationException.InvalidCallback()
            }
            val query = uri.rawQuery ?: throw MobileAuthenticationException.InvalidCallback()
            val params = query.split("&").filter { it.isNotEmpty() }.groupBy(
                keySelector = { it.substringBefore("=") },
                valueTransform = {
                    val raw = it.substringAfter("=", "")
                    URLDecoder.decode(raw, StandardCharsets.UTF_8.name())
                }
            )
            if (params["state"]?.size != 1 || params["state"]?.first() != expectedState) {
                throw MobileAuthenticationException.StateMismatch()
            }
            val code = params["code"]?.singleOrNull()
                ?: throw MobileAuthenticationException.InvalidCallback()
            if (code.isEmpty() || code.toByteArray().size > 1_024) {
                throw MobileAuthenticationException.InvalidCallback()
            }
            return code
        }
    }
}
