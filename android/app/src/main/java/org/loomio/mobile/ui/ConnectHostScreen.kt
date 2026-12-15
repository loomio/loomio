package org.loomio.mobile.ui

import androidx.compose.animation.AnimatedVisibility
import androidx.compose.foundation.Image
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.widthIn
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Button
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.TopAppBar
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalUriHandler
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import kotlinx.coroutines.launch
import org.loomio.mobile.R
import org.loomio.mobile.service.ConnectionStore
import org.loomio.mobile.service.ConnectionStoreUiState

private const val PRIMARY_HOST_ADDRESS = "https://www.loomio.com"
private const val PRIVACY_POLICY_URL = "https://www.loomio.com/policy/privacy/"

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun ConnectHostScreen(
    uiState: ConnectionStoreUiState,
    store: ConnectionStore,
    onLaunchBrowser: (String) -> Unit,
    isSheet: Boolean,
    onDismiss: () -> Unit
) {
    var hostInput by remember { mutableStateOf("") }
    var showCustomHost by remember { mutableStateOf(false) }
    val scope = rememberCoroutineScope()
    val uriHandler = LocalUriHandler.current

    Scaffold(
        topBar = {
            if (isSheet) {
                TopAppBar(
                    title = { Text("Add a Loomio server") },
                    navigationIcon = {
                        TextButton(
                            enabled = !uiState.isConnecting,
                            onClick = onDismiss
                        ) { Text("Cancel") }
                    }
                )
            }
        }
    ) { padding ->
        Column(
            modifier = Modifier
                .fillMaxSize()
                .padding(padding)
                .verticalScroll(rememberScrollState())
                .padding(horizontal = 24.dp, vertical = 32.dp),
            horizontalAlignment = Alignment.CenterHorizontally,
            verticalArrangement = Arrangement.spacedBy(16.dp)
        ) {
            Spacer(Modifier.height(24.dp))

            Image(
                painter = painterResource(id = R.drawable.loomio_wordmark),
                contentDescription = "Loomio",
                modifier = Modifier.height(36.dp)
            )

            Text(
                text = "Collaborative decision making",
                style = MaterialTheme.typography.bodyMedium,
                color = MaterialTheme.colorScheme.onSurfaceVariant,
                textAlign = TextAlign.Center
            )

            Spacer(Modifier.height(12.dp))

            Column(
                modifier = Modifier
                    .fillMaxWidth()
                    .widthIn(max = 400.dp),
                horizontalAlignment = Alignment.CenterHorizontally,
                verticalArrangement = Arrangement.spacedBy(12.dp)
            ) {
                Button(
                    modifier = Modifier
                        .fillMaxWidth()
                        .height(50.dp),
                    enabled = !uiState.isConnecting,
                    onClick = {
                        scope.launch {
                            store.connectDirectly(PRIMARY_HOST_ADDRESS, onLaunchBrowser)
                        }
                    }
                ) {
                    if (uiState.isConnecting && uiState.connectionProposal == null) {
                        CircularProgressIndicator(
                            modifier = Modifier.size(20.dp),
                            strokeWidth = 2.dp
                        )
                    } else {
                        Text("Sign in to loomio.com")
                    }
                }

                if (uiState.connectionError != null && uiState.connectionProposal == null) {
                    Text(
                        text = uiState.connectionError,
                        color = MaterialTheme.colorScheme.error,
                        style = MaterialTheme.typography.bodySmall,
                        textAlign = TextAlign.Center
                    )
                }

                TextButton(
                    onClick = { showCustomHost = !showCustomHost }
                ) {
                    Text("Use another Loomio server")
                }

                AnimatedVisibility(visible = showCustomHost) {
                    Column(
                        modifier = Modifier.fillMaxWidth(),
                        verticalArrangement = Arrangement.spacedBy(10.dp)
                    ) {
                        OutlinedTextField(
                            value = hostInput,
                            onValueChange = { hostInput = it },
                            label = { Text("Server address") },
                            placeholder = { Text("https://loomio.example.org") },
                            singleLine = true,
                            modifier = Modifier.fillMaxWidth()
                        )

                        Text(
                            text = "Enter the HTTPS address supplied by your organization's Loomio administrator.",
                            style = MaterialTheme.typography.bodySmall,
                            color = MaterialTheme.colorScheme.onSurfaceVariant
                        )

                        OutlinedButton(
                            modifier = Modifier.fillMaxWidth(),
                            enabled = hostInput.isNotBlank() && !uiState.isConnecting,
                            onClick = { store.proposeConnection(hostInput) }
                        ) {
                            Text("Connect")
                        }
                    }
                }
            }

            Spacer(Modifier.weight(1f, fill = true))

            TextButton(onClick = { uriHandler.openUri(PRIVACY_POLICY_URL) }) {
                Text(
                    text = "Privacy Policy",
                    style = MaterialTheme.typography.bodySmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant
                )
            }
        }
    }

    val proposal = uiState.connectionProposal
    if (proposal != null) {
        AlertDialog(
            onDismissRequest = { if (!uiState.isConnecting) store.cancelConnectionProposal() },
            title = { Text("Connect to Loomio server?") },
            text = {
                Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                    Text("Sign in to ${proposal.origin} in your browser.")
                    if (uiState.isConnecting) {
                        Row(horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                            CircularProgressIndicator()
                            Text("Waiting for sign-in…")
                        }
                    }
                    uiState.connectionError?.let { err ->
                        Text(err, color = MaterialTheme.colorScheme.error)
                    }
                }
            },
            confirmButton = {
                Button(
                    enabled = !uiState.isConnecting,
                    onClick = { scope.launch { store.confirmConnection(onLaunchBrowser) } }
                ) {
                    Text("Continue")
                }
            },
            dismissButton = {
                TextButton(
                    enabled = !uiState.isConnecting,
                    onClick = { store.cancelConnectionProposal() }
                ) {
                    Text("Cancel")
                }
            }
        )
    }
}
