import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var appState: AppState
    @State private var remindersOn: Bool = false
    @State private var reminderTime: Date = Calendar.current.date(bySettingHour: 9, minute: 0, second: 0, of: Date())!

    var body: some View {
        Form {
            Section("Напоминания") {
                Toggle("Ежедневное напоминание", isOn: $remindersOn)
                if remindersOn {
                    DatePicker("Время", selection: $reminderTime, displayedComponents: .hourAndMinute)
                }
            }

            Section("О приложении") {
                HStack {
                    Text("Версия")
                    Spacer()
                    Text(Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0")
                        .foregroundColor(.secondary)
                }
            }
        }
        .navigationTitle("Настройки")
        .onAppear {
            if let time = appState.dailyReminderTime {
                remindersOn = true
                reminderTime = time
            } else {
                remindersOn = false
            }
        }
        .onChange(of: remindersOn) { on in
            appState.setDailyReminder(time: on ? reminderTime : nil)
        }
        .onChange(of: reminderTime) { newValue in
            if remindersOn {
                appState.setDailyReminder(time: newValue)
            }
        }
    }
}
