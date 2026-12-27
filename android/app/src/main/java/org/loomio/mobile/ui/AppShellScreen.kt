package org.loomio.mobile.ui

import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Add
import androidx.compose.material.icons.filled.Check
import androidx.compose.material.icons.filled.Dns
import androidx.compose.material.icons.filled.Notifications
import androidx.compose.material.icons.filled.Settings
import androidx.compose.material.icons.filled.Warning
import androidx.compose.material3.Button
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.DropdownMenu
import androidx.compose.material3.DropdownMenuItem
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.TopAppBar
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.key
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.unit.dp
import androidx.compose.ui.zIndex
import kotlinx.coroutines.launch
import org.loomio.mobile.BuildConfig
import org.loomio.mobile.service.ConnectionStore
import org.loomio.mobile.service.ConnectionStoreUiState

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun AppShellScreen(
    uiState: ConnectionStoreUiState,
    store: ConnectionStore,
    fcmToken: String?,
    notificationAuthorization: String,
    onRequestPushAuthorization: () -> Unit,
    onLaunchBrowser: (String) -> Unit,
    onOpenExternalUrl: (String) -> Unit
) {
    var serverMenuExpanded by remember { mutableStateOf(false) }
    val scope = rememberCoroutineScope()

    when {
        uiState.addHostPresented || uiState.connectionProposal != null -> {
            ConnectHostScreen(
                uiState = uiState,
                store = store,
                onLaunchBrowser = onLaunchBrowser,
                isSheet = true,
                onDismiss = {
                    store.cancelConnectionProposal()
                    store.setAddHostPresented(false)
                }
            )
            return
        }
        uiState.settingsPresented -> {
            SettingsScreen(
                uiState = uiState,
                store = store,
                fcmToken = fcmToken,
                onLaunchBrowser = onLaunchBrowser,
                onAddServer = {
                    store.setSettingsPresented(false)
                    store.setAddHostPresented(true)
                },
                onDismiss = { store.setSettingsPresented(false) }
            )
            return
        }
        uiState.activityPresented -> {
            CombinedActivitySheet(
                uiState = uiState,
                store = store,
                onDismiss = { store.setActivityPresented(false) }
            )
            return
        }
    }

    Scaffold(
        topBar = {
            Column {
                if (uiState.showsTopBar) {
                    TopAppBar(
                        title = {
                            Box {
                                TextButton(onClick = { serverMenuExpanded = true }) {
                                    Icon(Icons.Default.Dns, contentDescription = null)
                                    Text("  ${uiState.connectedHost?.displayName ?: "Loomio servers"}")
                                }
                                DropdownMenu(
                                    expanded = serverMenuExpanded,
                                    onDismissRequest = { serverMenuExpanded = false }
                                ) {
                                    uiState.connections.forEach { conn ->
                                        DropdownMenuItem(
                                            text = { Text(conn.host.displayName) },
                                            leadingIcon = {
                                                if (conn.host.id == uiState.selectedHostId) {
                                                    Icon(Icons.Default.Check, contentDescription = null)
                                                }
                                            },
                                            onClick = {
                                                serverMenuExpanded = false
                                                store.select(conn.host.id)
                                            }
                                        )
                                    }
                                    HorizontalDivider()
                                    DropdownMenuItem(
                                        text = { Text("Add a Loomio server") },
                                        leadingIcon = { Icon(Icons.Default.Add, contentDescription = null) },
                                        onClick = {
                                            serverMenuExpanded = false
                                            store.setAddHostPresented(true)
                                        }
                                    )
                                }
                            }
                        },
                        actions = {
                            IconButton(onClick = { store.setActivityPresented(true) }) {
                                Icon(Icons.Default.Notifications, contentDescription = "Activity")
                            }
                            IconButton(onClick = { store.setSettingsPresented(true) }) {
                                Icon(Icons.Default.Settings, contentDescription = "Settings")
                            }
                        }
                    )
                }

                val selected = uiState.selectedConnection
                if (selected != null && selected.needsReauthentication) {
                    Surface(
                        color = MaterialTheme.colorScheme.secondaryContainer,
                        tonalElevation = 2.dp
                    ) {
                        Row(
                            modifier = Modifier
                                .fillMaxWidth()
                                .padding(horizontal = 16.dp, vertical = 10.dp),
                            verticalAlignment = Alignment.CenterVertically
                        ) {
                            Icon(
                                imageVector = Icons.Default.Warning,
                                contentDescription = null,
                                tint = MaterialTheme.colorScheme.error
                            )
                            Spacer(Modifier.width(10.dp))
                            Text(
                                text = "Notifications paused. Sign in again to reconnect ${selected.host.displayName}.",
                                style = MaterialTheme.typography.bodySmall,
                                modifier = Modifier.weight(1f)
                            )
                            Spacer(Modifier.width(8.dp))
                            Button(
                                enabled = !selected.isReconnecting,
                                onClick = {
                                    scope.launch {
                                        store.reconnect(
                                            hostId = selected.host.id,
                                            launchBrowser = onLaunchBrowser,
                                            fcmToken = fcmToken,
                                            environment = BuildConfig.PUSH_ENVIRONMENT
                                        )
                                    }
                                }
                            ) {
                                if (selected.isReconnecting) {
                                    CircularProgressIndicator(modifier = Modifier.size(16.dp), strokeWidth = 2.dp)
                                } else {
                                    Text("Reconnect")
                                }
                            }
                        }
                    }
                    HorizontalDivider()
                }
            }
        }
    ) { padding ->
        Box(
            modifier = Modifier
                .fillMaxSize()
                .padding(padding)
        ) {
            uiState.connections.forEach { conn ->
                val isSelected = conn.host.id == uiState.selectedHostId
                key(conn.host.id) {
                    LoomioWebView(
                        connection = conn,
                        isSelected = isSelected,
                        onConsumeBootstrap = { store.consumeWebSessionBootstrap(conn.host.id) },
                        onConsumeDestination = { store.consumeWebDestination(conn.host.id) },
                        onOpenExternalUrl = onOpenExternalUrl,
                        onNativeBridgeAction = { action ->
                            if (uiState.selectedHostId == conn.host.id) {
                                when (action) {
                                    NativeBridgeAction.GET_CAPABILITIES -> Unit
                                    NativeBridgeAction.OPEN_ACTIVITY -> store.setActivityPresented(true)
                                    NativeBridgeAction.OPEN_SETTINGS -> store.setSettingsPresented(true)
                                    NativeBridgeAction.REQUEST_PUSH_AUTHORIZATION -> onRequestPushAuthorization()
                                    NativeBridgeAction.SEND_TEST_PUSH -> store.sendTestPush(
                                        hostId = conn.host.id,
                                        fcmToken = fcmToken,
                                        environment = BuildConfig.PUSH_ENVIRONMENT
                                    )
                                }
                            }
                            notificationAuthorization to conn.pushRegistered
                        },
                        modifier = Modifier
                            .fillMaxSize()
                            .zIndex(if (isSelected) 1f else 0f)
                            .alpha(if (isSelected) 1f else 0f)
                    )
                }
            }
        }
    }
}
