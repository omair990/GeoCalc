import Foundation

struct SettingsModel: Codable, Equatable {
    var theme: AppTheme = .system
    var hapticsEnabled: Bool = true
    var reduceMotion: Bool = false
    var groupingEnabled: Bool = true
    var precision: Int = 10

    static let `default` = SettingsModel()
}
