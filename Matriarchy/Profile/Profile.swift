import SwiftUI
import UserNotifications

protocol ReminderService {
    func authorization() async -> UNAuthorizationStatus
    func request() async throws -> Bool
    func schedule(hour: Int, minute: Int) async throws
    func cancel()
}

struct LocalService: ReminderService {
    let center = UNUserNotificationCenter.current()
    let identifier = "daily.alignment"

    func authorization() async -> UNAuthorizationStatus {
        await center.notificationSettings().authorizationStatus
    }

    func request() async throws -> Bool {
        try await center.requestAuthorization(options: [.alert, .sound])
    }

    func schedule(hour: Int, minute: Int) async throws {
        let content = UNMutableNotificationContent()
        content.title = "A moment for you"
        content.body = "Take a quiet pause when you’re ready."
        let trigger = UNCalendarNotificationTrigger(
            dateMatching: DateComponents(hour: hour, minute: minute), repeats: true)
        try await center.add(UNNotificationRequest(identifier: identifier, content: content, trigger: trigger))
    }

    func cancel() {
        center.removePendingNotificationRequests(withIdentifiers: [identifier])
        center.removeDeliveredNotifications(withIdentifiers: [identifier])
    }
}

@MainActor
final class Reminders: ObservableObject {
    private let service: any ReminderService
    @Published var busy = false
    @Published var denied = false
    @Published var failed = false
    @Published var enabled = UserDefaults.standard.bool(forKey: "daily") {
        didSet { UserDefaults.standard.set(enabled, forKey: "daily") }
    }

    init(service: any ReminderService = LocalService()) { self.service = service }

    func refresh() async {
        guard !busy else { return }
        let status = await service.authorization()
        guard !busy else { return }
        denied = status == .denied
        if denied || status == .notDetermined {
            service.cancel()
            enabled = false
        }
    }

    func change(to value: Bool, minutes: Int) async {
        guard !busy else { return }
        busy = true
        failed = false
        defer { busy = false }
        guard value else {
            service.cancel()
            enabled = false
            return
        }
        do {
            guard try await service.request() else {
                denied = true
                return
            }
            denied = false
            try await service.schedule(hour: minutes / 60, minute: minutes % 60)
            enabled = true
        } catch {
            failed = true
        }
    }
}

struct Profile: View {
    @Binding var welcomed: Bool
    @EnvironmentObject private var reminders: Reminders
    @Environment(\.scenePhase) private var phase
    @Environment(\.clock) private var clock
    @Environment(\.openURL) private var openURL
    @AppStorage("interest") private var interest = "Psalms"
    @AppStorage("minutes") private var minutes = 480

    var body: some View {
        Page(title: welcomed ? "Profile" : "Return to Your Power.") {
            Text("Reclaim · Remember · Align · Manifest · Rise")
            Panel {
                Text("What are you calling in?").font(.headline)
                IntentionPicker()
                Text("Where would you like to begin?")
                Picker("Spiritual interest", selection: $interest) {
                    ForEach(["Psalms", "Rituals", "Astrology"], id: \.self) { Text($0).tag($0) }
                }.pickerStyle(.menu)
                Text("No personal details required. Change these choices anytime.").font(.footnote)
            }
            Panel(tone: .emerald) {
                DatePicker("Local time", selection: Binding(
                    get: {
                        clock.calendar.date(from: DateComponents(hour: minutes / 60, minute: minutes % 60))
                            ?? clock.now()
                    },
                    set: { date in
                        minutes = clock.calendar.component(.hour, from: date) * 60
                            + clock.calendar.component(.minute, from: date)
                    }), displayedComponents: .hourAndMinute)
                    .disabled(reminders.enabled || reminders.busy)
                Toggle("Daily reminder", isOn: Binding(
                    get: { reminders.enabled },
                    set: { value in Task { await reminders.change(to: value, minutes: minutes) } }
                )).disabled(reminders.busy)
                Text(reminders.enabled ? "Turn off to adjust the time." : "Optional · A discreet prompt with no journal details.")
                if reminders.busy { ProgressView("Updating reminder") }
                if reminders.denied {
                    Text("Notifications are blocked. Allow them in Settings, then enable here.")
                    Button("Open Settings") {
                        if let url = URL(string: UIApplication.openSettingsURLString) { openURL(url) }
                    }
                }
                if reminders.failed { Text("Couldn’t schedule your reminder. Try again.") }
            }
            if !welcomed {
                Button("Begin my practice") { welcomed = true }
                    .buttonStyle(.borderedProminent).foregroundStyle(Color.obsidian)
                    .disabled(reminders.busy)
            }
        }.task(id: phase) {
            if phase == .active { await reminders.refresh() }
        }
    }
}
