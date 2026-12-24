import SwiftUI

@main
struct ReyDecryptApp: App {
    var body: some Scene {
        WindowGroup { ContentView() }
    }
}

struct ContentView: View {
    @State private var appStoreURL = ""
    @State private var status = "Paste an App Store link to begin."
    @State private var appID: String?

    private var parsedURL: URL? {
        guard let url = URL(string: appStoreURL.trimmingCharacters(in: .whitespacesAndNewlines)),
              let host = url.host?.lowercased(),
              (host == "apps.apple.com" || host == "itunes.apple.com"),
              url.pathComponents.contains(where: { $0.hasPrefix("id") && $0.dropFirst(2).allSatisfy(\.isNumber) })
        else { return nil }
        return url
    }

    private var parsedID: String? {
        guard let url = parsedURL else { return nil }
        return url.pathComponents.first(where: { $0.hasPrefix("id") && $0.dropFirst(2).allSatisfy(\.isNumber) })?.dropFirst(2).description
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("App Store source") {
                    TextField("https://apps.apple.com/app/id…", text: $appStoreURL, axis: .vertical)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .keyboardType(.URL)
                    if let parsedID {
                        LabeledContent("App Store ID", value: parsedID)
                    }
                    Button("Validate link") {
                        appID = parsedID
                        status = parsedID == nil ? "That does not look like a valid App Store app link." : "Link validated. This companion does not download or decrypt App Store binaries."
                    }
                    .disabled(parsedURL == nil)
                    if let url = parsedURL {
                        ShareLink(item: url) { Label("Share validated link", systemImage: "square.and.arrow.up") }
                    }
                }

                Section("What this build does") {
                    Label("Validates App Store URLs", systemImage: "checkmark.link")
                    Label("Keeps the app separate from ReyLab", systemImage: "arrow.branch")
                    Label("Provides a native iOS companion shell", systemImage: "iphone")
                }

                Section("Important limitation") {
                    Text("An App Store URL alone is not an IPA download. Paid apps require an Apple ID that owns the app, and App Store binaries use FairPlay protection. This app does not bypass DRM or retrieve paid apps. Authorized research/decryption must run on a compatible, user-controlled device.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                    Link("Open FairPlayed research project", destination: URL(string: "https://github.com/morzelowski/FairPlayed")!)
                }

                Section("Status") {
                    Text(status)
                        .font(.subheadline)
                }
            }
            .navigationTitle("ReyDecrypt")
            .navigationBarTitleDisplayMode(.inline)
        }
        .tint(.indigo)
    }
}
