import SwiftUI
import GhosttyKit

/// A view that displays the command execution status in a tab
struct TabStatusIndicatorView: View {
    @ObservedObject var surfaceView: Ghostty.SurfaceView

    var body: some View {
        Group {
            switch surfaceView.commandState {
            case .idle:
                EmptyView()

            case .running:
                Image(systemName: "record.circle.fill")
                    .foregroundColor(.red)
                    .help("Command running")

            case .success:
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(.green)
                    .help("Command succeeded")

            case .failed:
                Image(systemName: "xmark.circle.fill")
                    .foregroundColor(.red)
                    .help("Command failed")
            }
        }
        .imageScale(.small)
        .padding(.trailing, 4)
    }
}
