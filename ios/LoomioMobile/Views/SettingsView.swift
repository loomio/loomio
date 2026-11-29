import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var connectionStore: ConnectionStore
    @Environment(\.dismiss) private var dismiss
    @State private var confirmDisconnect = false
    let onAddServer: () -> Void

    init(onAddServer: @escaping () -> Void = {}) {
        self.onAddServer = onAddServer
    }

    private var activeConnection: HostConnection? {
        connectionStore.selectedConnection
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Loomio servers") {
                    ForEach(connectionStore.connections) { server in
                        Button {
                            connectionStore.select(server)
                        } label: {
                            HStack {
                                Label(
                                    server.host.displayName,
                                    systemImage: connectionStore.selectedHostID == server.id ? "checkmark.circle.fill" : "globe"
                                )
                                Spacer()
                                if connectionStore.selectedHostID == server.id {
                                    Text("Active")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                            }
                        }
                        .foregroundStyle(.primary)
                        .accessibilityIdentifier("settingsServer-\(server.id.uuidString)")
                    }

                    Button("Add a Loomio server", systemImage: "plus") {
                        onAddServer()
                    }
                    .accessibilityIdentifier("settingsAddServerButton")
                }

                if let connection = activeConnection {
                    let host = connection.host

                    Section("Current server") {
                        LabeledContent("Host", value: host.displayName)
                        LabeledContent("Secure connection", value: host.origin.scheme?.uppercased() ?? "HTTPS")
                    }

                    if let error = connection.pushRegistrationError {
                        Section("Notifications") {
                            Text(error).foregroundStyle(.secondary)
                        }
                    }

                    if connection.pushRegistered {
                        Section("Notifications") {
                            Button("Send test notification") {
                                Task { await connection.sendTestPush() }
                            }
                            .disabled(connection.isUpdatingPush)
                        }
                    }

                    Section("Privacy") {
                        Text("Loomio login data stays in the isolated web container. This host can request the limited native actions shown in the app, but cannot access credentials or tokens.")
                    }

                    Section {
                        Button("Disconnect \(host.displayName)", role: .destructive) { confirmDisconnect = true }
                            .disabled(connection.isDisconnecting)
                            .accessibilityIdentifier("disconnectButton")
                    } footer: {
                        Text("Disconnecting removes this host's stored session, website data, and notifications from this device. Your other servers stay connected.")
                    }
                }
            }
            .navigationTitle("Settings")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Done") { dismiss() }
                }
            }
            .confirmationDialog(
                "Disconnect from \(activeConnection?.host.displayName ?? "this Loomio host")?",
                isPresented: $confirmDisconnect,
                titleVisibility: .visible
            ) {
                Button("Disconnect and remove data", role: .destructive) {
                    guard let connection = activeConnection else { return }
                    Task {
                        await connectionStore.disconnect(connection)
                        dismiss()
                    }
                }
            }
        }
    }
}
