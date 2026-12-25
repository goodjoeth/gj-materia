// Lang.swift - the launcher's two languages: English (the default) and Thai, chosen in Settings
// and kept in the app's defaults (uiLanguage = "en" | "th"). Every string is written in both at
// its place, L("ไทย", "English"); changing the language reopens the app.
import Foundation
#if os(macOS)
import AppKit
#endif

enum Lang {
    static let key = "uiLanguage"
    static let thai: Bool = UserDefaults.standard.string(forKey: key) == "th"

    /// Switch and reopen the app, so every page (and the overlay) is drawn in the new language.
    static func set(thai: Bool) {
        guard thai != Lang.thai else { return }
        UserDefaults.standard.set(thai ? "th" : "en", forKey: key)
        UserDefaults.standard.synchronize()
        #if os(macOS)
        reopenApp()
        #endif
    }

    #if os(macOS)
    static func reopenApp() {
        let cfg = NSWorkspace.OpenConfiguration()
        cfg.createsNewApplicationInstance = true
        // The same data folder (FF7_HOME) as this run; a normal launch has none of these.
        cfg.environment = ProcessInfo.processInfo.environment.filter { $0.key.hasPrefix("FF7_") }
        NSWorkspace.shared.openApplication(at: Bundle.main.bundleURL, configuration: cfg) { _, error in
            DispatchQueue.main.async {
                if let error { NSApp.presentError(error); return }      // no new one: stay open
                NSApp.windows.forEach { $0.preventsApplicationTerminationWhenModal = false }   // an open sheet refuses to quit
                NSApp.terminate(nil)
            }
        }
    }
    #endif
}

/// The string in the chosen language.
@inline(__always) func L(_ th: String, _ en: String) -> String { Lang.thai ? th : en }
