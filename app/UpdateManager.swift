//
//  UpdateManager.swift
//  HyperVibe
//
//  One long-lived Sparkle controller for signed background updates. Preferences are mirrored from
//  config.jsonc instead of being split between JSON and Sparkle's UserDefaults-backed controls.
//

import AppKit
// This fork publishes full installers through GitHub Releases.
@MainActor
final class UpdateManager: NSObject {
    var onUpdateAvailable: ((String) -> Void)?
    var onUpdateCleared: (() -> Void)?

    func start(automaticChecks: Bool, automaticDownloads: Bool) {}
    func apply(automaticChecks: Bool, automaticDownloads: Bool) {}

    func checkForUpdates() {
        let releases = URL(string: "https://github.com/fang-zeqiang/HyperVibe-A2540/releases")!
        NSWorkspace.shared.open(releases)
    }
}
