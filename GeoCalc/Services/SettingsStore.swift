import Foundation
import SwiftUI

@Observable
final class SettingsStore {
    var settings: SettingsModel {
        didSet { save() }
    }

    private let storageKey = "calcflow_settings"

    init() {
        if let data = UserDefaults.standard.data(forKey: storageKey),
           let decoded = try? JSONDecoder().decode(SettingsModel.self, from: data) {
            self.settings = decoded
        } else {
            self.settings = .default
        }
    }

    var theme: AppTheme {
        get { settings.theme }
        set { settings.theme = newValue }
    }

    var hapticsEnabled: Bool {
        get { settings.hapticsEnabled }
        set { settings.hapticsEnabled = newValue }
    }

    var reduceMotion: Bool {
        get { settings.reduceMotion }
        set { settings.reduceMotion = newValue }
    }

    var groupingEnabled: Bool {
        get { settings.groupingEnabled }
        set { settings.groupingEnabled = newValue }
    }

    var precision: Int {
        get { settings.precision }
        set { settings.precision = newValue }
    }

    private func save() {
        if let data = try? JSONEncoder().encode(settings) {
            UserDefaults.standard.set(data, forKey: storageKey)
        }
    }
}
