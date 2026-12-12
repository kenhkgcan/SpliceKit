import SwiftUI
import AppKit

@main
struct SpliceKitApp: App {
    @StateObject private var model = PatcherModel()

    var body: some Scene {
        WindowGroup {
            WizardView {
                PatcherPanels(model: model)
            }
        }
        .windowStyle(.titleBar)
        .windowResizability(.contentSize)
        .commands {
            CommandGroup(after: .appInfo) {
                Button("View Releases on GitHub") {
                    openWebsite(
                        "https://github.com/latenitefilms/SpliceKit/releases"
                    )
                }
            }

            CommandGroup(replacing: .help) {
                Button("SpliceKit Help") {
                    openWebsite(
                        "https://splicekit.fcp.cafe/installation/"
                    )
                }
            }
        }

        Window("Logs", id: "log-panel") {
            LogPanelView(model: model)
        }
        .defaultSize(width: 600, height: 400)
    }

    private func openWebsite(_ address: String) {
        guard let url = URL(string: address) else {
            return
        }
        NSWorkspace.shared.open(url)
    }
}
