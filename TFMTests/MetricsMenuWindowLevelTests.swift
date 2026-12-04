// SPDX-FileCopyrightText: 2026 Kaede Akino
// SPDX-License-Identifier: GPL-3.0-only

import AppKit
import Testing

@testable import Termind

@Suite
@MainActor
struct MetricsMenuWindowLevelTests {
    @Test
    func theMenuBarPopoverStaysAboveAnotherAppsFullScreenWindow() {
        let window = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 320, height: 240), styleMask: [.borderless],
            backing: .buffered, defer: true)
        window.isReleasedWhenClosed = false
        defer { window.close() }
        window.collectionBehavior = [.ignoresCycle]

        MetricsMenuBarController.raiseAboveFullScreenContent(window)

        #expect(window.level > .mainMenu)
        #expect(window.level > .statusBar)
        #expect(window.collectionBehavior.contains(.fullScreenAuxiliary))
        #expect(window.collectionBehavior.contains(.moveToActiveSpace))
        #expect(window.collectionBehavior.contains(.ignoresCycle))
        #expect(!window.hidesOnDeactivate)
    }
}
