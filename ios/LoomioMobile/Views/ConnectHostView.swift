import SwiftUI

struct ConnectHostView: View {
    @EnvironmentObject private var connectionStore: ConnectionStore
    @State private var hostAddress = ""
    @State private var showCustomHost = false
    @State private var errorMessage: String?

    private static let primaryHostAddress = "https://www.loomio.com"
    private static let privacyPolicyURL = URL(string: "https://www.loomio.com/policy/privacy/")!

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 28) {
                    Spacer(minLength: 28)

                    VStack(spacing: 14) {
                        Image("LoomioWordmark")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 36)
                            .accessibilityLabel("Loomio")

                        Text("Collaborative decision making")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                    }

                    VStack(spacing: 14) {
                        Button {
                            errorMessage = nil
                            Task { await connectionStore.connectDirectly(to: Self.primaryHostAddress) }
                        } label: {
                            Group {
                                if connectionStore.isConnecting {
                                    ProgressView()
                                        .tint(.white)
                                } else {
                                    Text("Sign in to loomio.com")
                                        .fontWeight(.semibold)
                                }
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 6)
                        }
                        .buttonStyle(.borderedProminent)
                        .controlSize(.large)
                        .disabled(connectionStore.isConnecting)
                        .accessibilityIdentifier("hostPreset-loomio.com")

                        if let error = errorMessage ?? (connectionStore.connectionProposal == nil ? connectionStore.connectionError : nil) {
                            Text(error)
                                .font(.footnote)
                                .foregroundStyle(.red)
                                .multilineTextAlignment(.center)
                                .accessibilityIdentifier("connectionError")
                        }

                        Button {
                            withAnimation(.easeInOut(duration: 0.2)) {
                                showCustomHost.toggle()
                            }
                        } label: {
                            Label(
                                "Use another Loomio server",
                                systemImage: showCustomHost ? "chevron.up" : "chevron.down"
                            )
                            .font(.subheadline)
                        }
                        .buttonStyle(.plain)
                        .foregroundStyle(.secondary)
                        .padding(.top, 4)
                        .accessibilityIdentifier("toggleCustomHostButton")

                        if showCustomHost {
                            VStack(alignment: .leading, spacing: 10) {
                                TextField("https://loomio.example.org", text: $hostAddress)
                                    .textFieldStyle(.roundedBorder)
                                    .textContentType(.URL)
                                    .keyboardType(.URL)
                                    .textInputAutocapitalization(.never)
                                    .autocorrectionDisabled()
                                    .submitLabel(.go)
                                    .onSubmit { connectCustomHost() }
                                    .accessibilityIdentifier("hostAddress")

                                Text("Enter the HTTPS address supplied by your organization's Loomio administrator.")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)

                                Button("Connect") { connectCustomHost() }
                                    .buttonStyle(.bordered)
                                    .frame(maxWidth: .infinity)
                                    .disabled(hostAddress.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || connectionStore.isConnecting)
                                    .accessibilityIdentifier("connectButton")

#if DEBUG
                                Button("Use local development server") {
                                    hostAddress = "http://localhost:8080"
                                    connectCustomHost()
                                }
                                .font(.footnote)
                                .frame(maxWidth: .infinity)
                                .accessibilityIdentifier("localDevelopmentButton")
#endif
                            }
                            .padding(.top, 4)
                        }
                    }
                    .frame(maxWidth: 400)

                    Spacer(minLength: 24)

                    Link("Privacy Policy", destination: Self.privacyPolicyURL)
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .padding(.bottom, 12)
                }
                .padding(.horizontal, 24)
                .frame(maxWidth: .infinity)
            }
            .toolbar {
                if !connectionStore.connections.isEmpty {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Cancel") { connectionStore.addHostPresented = false }
                            .disabled(connectionStore.isConnecting)
                    }
                }
            }
        }
    }

    private func connectCustomHost() {
        do {
            try connectionStore.proposeConnection(to: hostAddress)
            errorMessage = nil
        } catch {
            errorMessage = (error as? LocalizedError)?.errorDescription ?? error.localizedDescription
        }
    }
}

struct ConnectionProposalView: View {
    @EnvironmentObject private var connectionStore: ConnectionStore
    let proposal: ConnectionProposal

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Image(systemName: "person.crop.circle.badge.checkmark")
                    .font(.system(size: 56))
                    .foregroundStyle(.tint)

                VStack(spacing: 8) {
                    Text("Connect to this Loomio host?")
                        .font(.title2.bold())
                    Text(proposal.origin.absoluteString)
                        .font(.body.monospaced())
                        .multilineTextAlignment(.center)
                    Text(proposal.origin.scheme == "https"
                        ? "The app will verify this host and then open a secure system browser for sign-in."
                        : "The app will verify this local development server and then open the system browser for sign-in.")
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                }

                if let error = connectionStore.connectionError {
                    Text(error)
                        .foregroundStyle(.red)
                        .multilineTextAlignment(.center)
                        .accessibilityIdentifier("connectionError")
                }

                Button {
                    Task { await connectionStore.confirmConnection() }
                } label: {
                    if connectionStore.isConnecting {
                        ProgressView().frame(maxWidth: .infinity)
                    } else {
                        Text("Continue to Sign In").frame(maxWidth: .infinity)
                    }
                }
                .buttonStyle(.borderedProminent)
                .disabled(connectionStore.isConnecting)
                .accessibilityIdentifier("confirmConnectionButton")

                Spacer()
            }
            .padding()
            .navigationTitle("Loomio")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { connectionStore.cancelConnectionProposal() }
                        .disabled(connectionStore.isConnecting)
                }
            }
        }
    }
}
