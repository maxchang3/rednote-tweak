import SafariServices
import SwiftUI

@main
struct RedNoteTweakApp: App {
    var body: some Scene {
        Window("小红 RedNote Tweak", id: "main") {
            ContentView()
        }
        .windowResizability(.contentSize)
        .windowStyle(.hiddenTitleBar)
    }
}

private struct ContentView: View {
    @State private var refreshID: UUID? = UUID()
    @State private var watchingSafari = false
    @State private var status = ExtensionStatus.checking
    @State private var checking = false
    @State private var settingsError: NSError?
    @State private var safariError: NSError?

    private let extensionID = Bundle.main.bundleIdentifier! + ".Extension"
    private let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? ""

    var body: some View {
        VStack(spacing: 18) {
            VStack(spacing: 5) {
                Image(nsImage: NSApplication.shared.applicationIconImage)
                    .resizable()
                    .frame(width: 80, height: 80)
                Text("小红 RedNote Tweak").font(.title.bold())
                Text("v\(version)").foregroundStyle(.secondary)
            }
            statusView
            if let safariError {
                diagnostics("Couldn’t open Safari", error: safariError)
            } else if let settingsError {
                diagnostics("Open Safari → Settings → Extensions manually.", error: settingsError)
            }
            HStack(spacing: 12) {
                Button(status.canOpenSettings ? "Open Safari Settings" : "Open Safari") {
                    if status.canOpenSettings { openSettings() } else { openSafari() }
                }
                .buttonStyle(.borderedProminent)
                .tint(.red)
                if !status.canOpenSettings || settingsError != nil {
                    Button("Check Again") { refreshID = UUID() }.disabled(checking)
                }
            }
            .controlSize(.large)
            Link("GitHub", destination: URL(string: "https://github.com/maxchang3/rednote-tweak")!)
                .font(.callout)
        }
        .padding(28)
        .frame(width: 408)
        .fixedSize(horizontal: false, vertical: true)
        .onReceive(NSWorkspace.shared.notificationCenter.publisher(for: NSWorkspace.didActivateApplicationNotification)) { notification in
            let app = notification.userInfo?[NSWorkspace.applicationUserInfoKey] as? NSRunningApplication
            let isSafari = app?.bundleIdentifier == "com.apple.Safari"
            watchingSafari = isSafari
            refreshID = isSafari || app == NSRunningApplication.current ? UUID() : nil
        }
        .task(id: refreshID) {
            if refreshID != nil { await refresh() }
        }
    }

    @ViewBuilder private var statusView: some View {
        switch status {
        case .checking:
            ProgressView().controlSize(.small)
        case .enabled:
            Label("Safari extension enabled", systemImage: "checkmark.circle.fill")
                .foregroundStyle(.green)
        case .disabled:
            Label("Safari extension disabled", systemImage: "minus.circle")
                .foregroundStyle(.secondary)
        case .notFound:
            VStack(alignment: .leading, spacing: 12) {
                Text("Safari couldn’t find the extension").font(.headline)
                if ExtensionStatus.isAdHocBuild {
                    step(1, "In Safari Settings → Advanced, show features for web developers.")
                    step(2, "Under Developer, allow unsigned extensions for this session.")
                    step(3, "Under Extensions, enable 小红 RedNote Tweak.")
                    Text("Repeat step 2 after quitting Safari.")
                        .font(.callout).foregroundStyle(.secondary)
                } else {
                    Text("Move the app to Applications, reopen it, then check Safari Settings → Extensions.")
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(16)
            .background(.quaternary, in: RoundedRectangle(cornerRadius: 12))
        case .unavailable(let error):
            diagnostics("Couldn’t check extension status", error: error)
        }
    }

    private func step(_ number: Int, _ text: LocalizedStringKey) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 8) {
            Image(systemName: "\(number).circle.fill").foregroundStyle(.secondary)
            Text(text).fixedSize(horizontal: false, vertical: true)
        }
    }

    private func diagnostics(_ title: LocalizedStringKey, error: NSError?) -> some View {
        VStack(spacing: 8) {
            Text(title).multilineTextAlignment(.center)
            if let error {
                DisclosureGroup("Technical details") {
                    Text(verbatim: "\(error.domain) · \(error.code)\n\(error.localizedDescription)")
                        .font(.caption.monospaced())
                        .textSelection(.enabled)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .foregroundStyle(.secondary)
            }
        }
    }

    @MainActor private func refresh() async {
        if !watchingSafari {
            settingsError = nil
            safariError = nil
        }

        // SafariServices exposes a snapshot, not a notification when the user enables the extension.
        var attempt = 0
        while !Task.isCancelled {
            checking = true
            let result: ExtensionStatus
            do {
                let state = try await SFSafariExtensionManager.stateOfSafariExtension(withIdentifier: extensionID)
                result = state.isEnabled ? .enabled : .disabled
            } catch {
                result = ExtensionStatus(error: error as NSError)
            }
            guard !Task.isCancelled else { return }
            status = result
            checking = false

            guard let delay = result.retryDelay(attempt: attempt, watchingSafari: watchingSafari) else { return }
            attempt += 1
            try? await Task.sleep(for: delay)
        }
    }

    private func openSettings() {
        settingsError = nil
        safariError = nil
        SFSafariApplication.showPreferencesForExtension(withIdentifier: extensionID) { error in
            guard let error else { return }
            DispatchQueue.main.async {
                settingsError = error as NSError
                openSafari()
            }
        }
    }

    private func openSafari() {
        safariError = nil
        let workspace = NSWorkspace.shared
        guard let url = workspace.urlForApplication(withBundleIdentifier: "com.apple.Safari") else {
            safariError = CocoaError(.fileNoSuchFile) as NSError
            return
        }
        workspace.openApplication(at: url, configuration: .init()) { _, error in
            DispatchQueue.main.async { safariError = error as NSError? }
        }
    }
}
