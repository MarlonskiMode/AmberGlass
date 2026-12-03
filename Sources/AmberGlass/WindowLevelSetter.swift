import AppKit
import GlassKit
import SwiftUI

/// Keeps the host SwiftUI window at a fixed AppKit level so amber panes cannot bury it.
struct WindowLevelSetter: NSViewRepresentable {
    var level: NSWindow.Level = .controlPanel

    func makeNSView(context: Context) -> NSView {
        let view = NSView(frame: .zero)
        DispatchQueue.main.async { apply(to: view.window) }
        return view
    }

    func updateNSView(_ nsView: NSView, context: Context) {
        apply(to: nsView.window)
    }

    private func apply(to window: NSWindow?) {
        guard let window else { return }
        window.level = level
        window.hidesOnDeactivate = false
        window.collectionBehavior.insert([.canJoinAllSpaces, .fullScreenAuxiliary])
    }
}
