import SwiftUI

struct SettingsView: View {
    @Bindable var settingsStore: SettingsStore

    var body: some View {
        Form {
            // Appearance
            Section("Appearance") {
                Picker("Theme", selection: $settingsStore.settings.theme) {
                    ForEach(AppTheme.allCases) { theme in
                        Text(theme.displayName).tag(theme)
                    }
                }
            }

            // Feedback
            Section("Feedback") {
                Toggle("Haptic Feedback", isOn: $settingsStore.settings.hapticsEnabled)
                Toggle("Reduce Motion", isOn: $settingsStore.settings.reduceMotion)
            }

            // Formatting
            Section("Number Formatting") {
                Toggle("Grouping Separators", isOn: $settingsStore.settings.groupingEnabled)

                Stepper(
                    "Decimal Precision: \(settingsStore.precision)",
                    value: $settingsStore.settings.precision,
                    in: 0...15
                )
            }

            // About
            Section("About") {
                HStack {
                    Text("App")
                    Spacer()
                    Text("CalcFlow")
                        .foregroundStyle(.secondary)
                }
                HStack {
                    Text("Version")
                    Spacer()
                    Text("1.0.0")
                        .foregroundStyle(.secondary)
                }
            }
        }
        .navigationTitle("Settings")
        #if !os(macOS)
        .navigationBarTitleDisplayMode(.inline)
        #endif
    }
}

#Preview {
    NavigationStack {
        SettingsView(settingsStore: SettingsStore())
    }
    .preferredColorScheme(.dark)
}
