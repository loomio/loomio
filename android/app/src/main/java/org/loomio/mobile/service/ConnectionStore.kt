package org.loomio.mobile.service

import kotlinx.coroutines.coroutineScope
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.launch
import kotlinx.coroutines.sync.Mutex
import kotlinx.coroutines.sync.withLock
import kotlinx.serialization.Serializable
import kotlinx.serialization.encodeToString
import kotlinx.serialization.json.Json
import org.loomio.mobile.model.ActivityItem
import org.loomio.mobile.model.ConnectedHost
import org.loomio.mobile.model.ConnectionLinkParser
import org.loomio.mobile.model.ConnectionProposal
import org.loomio.mobile.model.MobileAuthenticationException
import org.loomio.mobile.model.MobileHostConfiguration
import org.loomio.mobile.model.MobileTokenResponse
import org.loomio.mobile.model.NavigationPolicy
import org.loomio.mobile.model.StoredDeviceCredential
import org.loomio.mobile.model.WebSessionBootstrap

interface HostListStorage {
    fun loadRaw(): String?
    fun saveRaw(json: String)
}

data class HostConnectionState(
    val host: ConnectedHost,
    val isDisconnecting: Boolean = false,
    val webSessionBootstrap: WebSessionBootstrap? = null,
    val webDestination: String? = null,
    val pushRegistered: Boolean = false,
    val registrationId: String? = null,
    val pushRegistrationError: String? = null,
    val isUpdatingPush: Boolean = false,
    val activity: List<ActivityItem> = emptyList(),
    val isLoadingActivity: Boolean = false,
    val activityError: String? = null,
    val nextActivityBeforeId: Int? = null,
    val notificationSignal: Int = 0
)

data class ServerActivityItem(
    val host: ConnectedHost,
    val activity: ActivityItem
) {
    val key: String get() = "${host.id}:${activity.id}"
}

data class ConnectionStoreUiState(
    val connections: List<HostConnectionState> = emptyList(),
    val selectedHostId: String? = null,
    val connectionProposal: ConnectionProposal? = null,
    val connectionError: String? = null,
    val isConnecting: Boolean = false,
    val activityPresented: Boolean = false,
    val addHostPresented: Boolean = false,
    val settingsPresented: Boolean = false
) {
    val selectedConnection: HostConnectionState?
        get() = connections.firstOrNull { it.host.id == selectedHostId }

    val connectedHost: ConnectedHost?
        get() = selectedConnection?.host

    val showsTopBar: Boolean
        get() = connections.size > 1

    val combinedActivity: List<ServerActivityItem>
        get() = connections
            .flatMap { conn -> conn.activity.map { ServerActivityItem(conn.host, it) } }
            .sortedWith(
                compareByDescending<ServerActivityItem> { it.activity.createdAt }
                    .thenBy { it.host.id }
                    .thenByDescending { it.activity.id }
            )
}

class ConnectionStore(
    private val storage: HostListStorage,
    private val authentication: MobileAuthenticationProviding,
    private val credentials: CredentialStore,
    private val clearHostData: suspend (ConnectedHost) -> Unit = {},
    private val allowLocalDebug: Boolean = false,
    private val onActiveHostChanged: (ConnectedHost?) -> Unit = {}
) {
    @Serializable
    private data class SavedConnections(
        val hosts: List<ConnectedHost>,
        val selectedHostId: String? = null
    )

    private val json = Json { ignoreUnknownKeys = true }
    private val refreshLocks = mutableMapOf<String, Mutex>()
    private val lockMapMutex = Mutex()

    private val _uiState = MutableStateFlow(loadInitialState())
    val uiState: StateFlow<ConnectionStoreUiState> = _uiState.asStateFlow()

    init {
        onActiveHostChanged(_uiState.value.connectedHost)
    }

    private fun loadInitialState(): ConnectionStoreUiState {
        val raw = storage.loadRaw() ?: return ConnectionStoreUiState()
        val saved = runCatching { json.decodeFromString<SavedConnections>(raw) }.getOrNull()
            ?: return ConnectionStoreUiState()
        val uniqueHosts = mutableListOf<ConnectedHost>()
        for (host in saved.hosts) {
            if (uniqueHosts.none { it.id == host.id || NavigationPolicy.matchesOrigin(it.origin, host.origin) }) {
                uniqueHosts.add(host)
            }
        }
        val connections = uniqueHosts.map { host ->
            val cred = credentials.load(host.id)
            HostConnectionState(
                host = host,
                pushRegistered = cred?.pushToken != null,
                registrationId = cred?.registrationId
            )
        }
        val selectedId = connections.firstOrNull { it.host.id == saved.selectedHostId }?.host?.id
            ?: connections.firstOrNull()?.host?.id
        return ConnectionStoreUiState(connections = connections, selectedHostId = selectedId)
    }

    fun select(hostId: String) {
        val current = _uiState.value
        val target = current.connections.firstOrNull { it.host.id == hostId } ?: return
        _uiState.update { it.copy(selectedHostId = hostId) }
        onActiveHostChanged(target.host)
        persist()
    }

    fun proposeConnection(input: String) {
        try {
            val proposal = ConnectionLinkParser.proposalForHostInput(input, allowLocalDebug)
            propose(proposal)
        } catch (e: Exception) {
            _uiState.update { it.copy(connectionError = e.message ?: "Invalid Loomio host.") }
        }
    }

    fun handleIncomingUrl(rawUrl: String) {
        try {
            val proposal = ConnectionLinkParser.parse(rawUrl, allowLocalDebug)
            propose(proposal)
        } catch (e: Exception) {
            _uiState.update { it.copy(connectionError = e.message ?: "Invalid connection link.") }
        }
    }

    private fun propose(proposal: ConnectionProposal) {
        val current = _uiState.value
        if (current.isConnecting) return
        val existing = current.connections.firstOrNull {
            NavigationPolicy.matchesOrigin(it.host.origin, proposal.origin)
        }
        if (existing != null) {
            select(existing.host.id)
            _uiState.update {
                it.copy(connectionProposal = null, addHostPresented = false, connectionError = null)
            }
        } else {
            _uiState.update { it.copy(connectionProposal = proposal, connectionError = null) }
        }
    }

    fun cancelConnectionProposal() {
        if (_uiState.value.isConnecting) return
        _uiState.update { it.copy(connectionProposal = null, connectionError = null) }
    }

    fun setAddHostPresented(presented: Boolean) {
        _uiState.update { it.copy(addHostPresented = presented) }
    }

    fun setActivityPresented(presented: Boolean) {
        _uiState.update { it.copy(activityPresented = presented) }
    }

    fun setSettingsPresented(presented: Boolean) {
        _uiState.update { it.copy(settingsPresented = presented) }
    }

    fun clearConnectionError() {
        _uiState.update { it.copy(connectionError = null) }
    }

    suspend fun confirmConnection(launchBrowser: (String) -> Unit) {
        val proposal = _uiState.value.connectionProposal ?: return
        performConnection(proposal, launchBrowser)
    }

    suspend fun connectDirectly(input: String, launchBrowser: (String) -> Unit) {
        if (_uiState.value.isConnecting) return
        val proposal = try {
            ConnectionLinkParser.proposalForHostInput(input, allowLocalDebug)
        } catch (e: Exception) {
            _uiState.update { it.copy(connectionError = e.message ?: "Invalid Loomio host.") }
            return
        }
        val existing = _uiState.value.connections.firstOrNull {
            NavigationPolicy.matchesOrigin(it.host.origin, proposal.origin)
        }
        if (existing != null) {
            select(existing.host.id)
            _uiState.update {
                it.copy(connectionProposal = null, addHostPresented = false, connectionError = null)
            }
            return
        }
        performConnection(proposal, launchBrowser)
    }

    private suspend fun performConnection(
        proposal: ConnectionProposal,
        launchBrowser: (String) -> Unit
    ) {
        if (_uiState.value.isConnecting) return
        _uiState.update { it.copy(isConnecting = true, connectionError = null) }
        try {
            val result = authentication.connect(proposal, launchBrowser)
            credentials.save(
                StoredDeviceCredential(
                    deviceId = result.token.device.id,
                    refreshToken = result.token.refreshToken
                ),
                result.host.id
            )
            val newConn = HostConnectionState(
                host = result.host,
                webSessionBootstrap = result.bootstrap
            )
            _uiState.update { state ->
                state.copy(
                    connections = state.connections + newConn,
                    selectedHostId = result.host.id,
                    connectionProposal = null,
                    addHostPresented = false,
                    isConnecting = false
                )
            }
            onActiveHostChanged(result.host)
            persist()
        } catch (e: Exception) {
            _uiState.update {
                it.copy(
                    isConnecting = false,
                    connectionError = e.message ?: "Unable to connect to Loomio."
                )
            }
        }
    }

    fun consumeWebSessionBootstrap(hostId: String) {
        updateConnection(hostId) { it.copy(webSessionBootstrap = null) }
    }

    fun consumeWebDestination(hostId: String) {
        updateConnection(hostId) { it.copy(webDestination = null) }
    }

    suspend fun registerPushIfPossible(fcmToken: String, environment: String) = coroutineScope {
        val hosts = _uiState.value.connections.map { it.host }
        for (host in hosts) {
            launch { registerPushForHost(host, fcmToken, environment) }
        }
    }

    private suspend fun registerPushForHost(host: ConnectedHost, fcmToken: String, environment: String) {
        val current = connectionFor(host.id) ?: return
        if (current.isDisconnecting) return
        updateConnection(host.id) { it.copy(pushRegistrationError = null) }
        try {
            val (config, token) = refreshedAccess(host)
            val registrationId = authentication.registerPush(
                fcmToken = fcmToken,
                environment = environment,
                accessToken = token.accessToken,
                configuration = config
            )
            if (connectionFor(host.id) == null) return
            val existing = credentials.load(host.id)
            if (existing != null) {
                credentials.save(
                    existing.copy(
                        pushToken = fcmToken,
                        pushEnvironment = environment,
                        registrationId = registrationId
                    ),
                    host.id
                )
            }
            updateConnection(host.id) {
                it.copy(pushRegistered = true, registrationId = registrationId, pushRegistrationError = null)
            }
        } catch (e: Exception) {
            updateConnection(host.id) { it.copy(pushRegistrationError = e.message ?: "Push registration failed.") }
        }
    }

    suspend fun sendTestPush(hostId: String) {
        val conn = connectionFor(hostId) ?: return
        if (conn.isDisconnecting || !conn.pushRegistered || conn.isUpdatingPush) return
        updateConnection(hostId) { it.copy(isUpdatingPush = true, pushRegistrationError = null) }
        try {
            val (config, token) = refreshedAccess(conn.host)
            authentication.sendTestPush(token.accessToken, config)
        } catch (e: Exception) {
            updateConnection(hostId) { it.copy(pushRegistrationError = e.message ?: "Unable to send test notification.") }
        } finally {
            updateConnection(hostId) { it.copy(isUpdatingPush = false) }
        }
    }

    suspend fun loadActivity(reset: Boolean = true) = coroutineScope {
        val hosts = _uiState.value.connections.map { it.host }
        for (host in hosts) {
            launch { loadActivityForHost(host, reset) }
        }
    }

    private suspend fun loadActivityForHost(host: ConnectedHost, reset: Boolean) {
        val conn = connectionFor(host.id) ?: return
        if (conn.isDisconnecting || conn.isLoadingActivity) return
        if (!reset && conn.nextActivityBeforeId == null) return
        updateConnection(host.id) { it.copy(isLoadingActivity = true, activityError = null) }
        try {
            val (config, token) = refreshedAccess(host)
            val page = authentication.activity(
                accessToken = token.accessToken,
                configuration = config,
                beforeId = if (reset) null else conn.nextActivityBeforeId
            )
            updateConnection(host.id) { state ->
                val merged = if (reset) {
                    page.activity
                } else {
                    val existingIds = state.activity.mapTo(HashSet()) { it.id }
                    state.activity + page.activity.filter { it.id !in existingIds }
                }
                state.copy(
                    activity = merged,
                    nextActivityBeforeId = page.nextBeforeId,
                    isLoadingActivity = false
                )
            }
        } catch (e: Exception) {
            updateConnection(host.id) {
                it.copy(isLoadingActivity = false, activityError = e.message ?: "Unable to load activity.")
            }
        }
    }

    suspend fun openActivity(item: ServerActivityItem) {
        val conn = connectionFor(item.host.id) ?: return
        val destination = item.activity.destinationUrl(conn.host)
        if (destination == null) {
            updateConnection(item.host.id) { it.copy(activityError = "This activity item has an invalid destination.") }
            return
        }
        select(item.host.id)
        updateConnection(item.host.id) { state ->
            state.copy(
                webDestination = destination,
                activity = state.activity.map {
                    if (it.id == item.activity.id) it.copy(viewed = true) else it
                }
            )
        }
        _uiState.update { it.copy(activityPresented = false) }
        if (!item.activity.viewed) {
            try {
                val (config, token) = refreshedAccess(conn.host)
                authentication.markActivityViewed(item.activity.id, token.accessToken, config)
            } catch (e: Exception) {
                updateConnection(item.host.id) { state ->
                    state.copy(
                        activityError = e.message,
                        activity = state.activity.map {
                            if (it.id == item.activity.id) it.copy(viewed = false) else it
                        }
                    )
                }
            }
        }
    }

    fun openNotification(registrationId: String?, destinationPath: String? = null) {
        val conn = if (registrationId != null) {
            _uiState.value.connections.firstOrNull { it.registrationId.equals(registrationId, ignoreCase = true) }
        } else {
            null
        }
        if (conn == null) {
            _uiState.update { it.copy(activityPresented = true, settingsPresented = false) }
            return
        }
        val destination = ActivityItem.resolveRelativeDestination(destinationPath, conn.host)
            ?: conn.host.notificationsUrl
        select(conn.host.id)
        updateConnection(conn.host.id) {
            it.copy(webDestination = destination, notificationSignal = it.notificationSignal + 1)
        }
        _uiState.update { it.copy(activityPresented = false, settingsPresented = false) }
    }

    fun recordForegroundNotification(registrationId: String?) {
        if (registrationId == null) return
        val conn = _uiState.value.connections.firstOrNull {
            it.registrationId.equals(registrationId, ignoreCase = true)
        } ?: return
        updateConnection(conn.host.id) { it.copy(notificationSignal = it.notificationSignal + 1) }
    }

    suspend fun disconnect(hostId: String) {
        val conn = connectionFor(hostId) ?: return
        if (conn.isDisconnecting) return
        val host = conn.host
        _uiState.update { state ->
            val remaining = state.connections.filterNot { it.host.id == hostId }
            val nextSelected = if (state.selectedHostId == hostId) {
                remaining.firstOrNull()?.host?.id
            } else {
                state.selectedHostId
            }
            state.copy(connections = remaining, selectedHostId = nextSelected)
        }
        onActiveHostChanged(_uiState.value.connectedHost)
        persist()

        val lock = lockFor(hostId)
        lock.withLock {
            val credential = credentials.load(hostId)
            if (credential != null) {
                runCatching { authentication.disconnect(host, credential) }
            }
            credentials.delete(hostId)
            clearHostData(host)
        }
    }

    suspend fun refreshedAccess(host: ConnectedHost): Pair<MobileHostConfiguration, MobileTokenResponse> {
        val lock = lockFor(host.id)
        return lock.withLock {
            val credential = credentials.load(host.id)
                ?: throw MobileAuthenticationException.InvalidResponse()
            val config = authentication.configuration(host)
            val token = authentication.refresh(host, credential)
            val latest = credentials.load(host.id) ?: credential
            credentials.save(
                StoredDeviceCredential(
                    deviceId = token.device.id,
                    refreshToken = token.refreshToken,
                    pushToken = latest.pushToken,
                    pushEnvironment = latest.pushEnvironment,
                    registrationId = latest.registrationId
                ),
                host.id
            )
            config to token
        }
    }

    private suspend fun lockFor(hostId: String): Mutex = lockMapMutex.withLock {
        refreshLocks.getOrPut(hostId) { Mutex() }
    }

    private fun connectionFor(hostId: String): HostConnectionState? =
        _uiState.value.connections.firstOrNull { it.host.id == hostId }

    private fun updateConnection(hostId: String, transform: (HostConnectionState) -> HostConnectionState) {
        _uiState.update { state ->
            state.copy(
                connections = state.connections.map { if (it.host.id == hostId) transform(it) else it }
            )
        }
    }

    private fun persist() {
        val state = _uiState.value
        val saved = SavedConnections(
            hosts = state.connections.map { it.host },
            selectedHostId = state.selectedHostId
        )
        storage.saveRaw(json.encodeToString(saved))
    }
}
