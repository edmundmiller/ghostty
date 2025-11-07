import SwiftUI
import GhosttyKit

/// A view that displays the command execution status in a tab using SVG icons
struct TabStatusIndicatorView: View {
    @ObservedObject var surfaceView: Ghostty.SurfaceView

    var body: some View {
        Group {
            switch surfaceView.commandState {
            case .idle:
                EmptyView()

            case .running:
                if let image = NSImage(named: "CommandRunning") {
                    Image(nsImage: image)
                        .help("Command running")
                }

            case .success:
                if let image = NSImage(named: "CommandSuccess") {
                    Image(nsImage: image)
                        .help("Command succeeded")
                }

            case .failed:
                if let image = NSImage(named: "CommandFailed") {
                    Image(nsImage: image)
                        .help("Command failed")
                }
            }
        }
        .frame(width: 12, height: 12)
        .padding(.trailing, 4)
    }
}
