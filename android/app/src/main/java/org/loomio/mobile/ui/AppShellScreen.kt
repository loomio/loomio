package org.loomio.mobile.ui

import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Add
import androidx.compose.material.icons.filled.Check
import androidx.compose.material.icons.filled.Dns
import androidx.compose.material.icons.filled.Notifications
import androidx.compose.material.icons.filled.Settings
import androidx.compose.material3.DropdownMenu
import androidx.compose.material3.DropdownMenuItem
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.TopAppBar
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.key
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.zIndex
import org.loomio.mobile.service.ConnectionStore
import org.loomio.mobile.service.ConnectionStoreUiState

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun AppShellScreen(
    uiState: ConnectionStoreUiState,
    store: ConnectionStore,
    notificationAuthorization: String,
    onRequestPushAuthorization: () -> Unit,
    onLaunchBrowser: (String) -> Unit,
    onOpenExternalUrl: (String) -> Unit
) {
    var serverMenuExpanded by remember { mutableStateOf(false) }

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
                                    NativeBridgeAction.SEND_TEST_PUSH -> store.sendTestPush(conn.host.id)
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
