import SwiftUI
import SwiftData

struct DayClock {
    var now: () -> Date = { Date() }
    var calendar: Calendar = .autoupdatingCurrent

    func planet(_ date: Date) -> String {
        ["Sun · expression", "Moon · care", "Mars · courage", "Mercury · communication",
         "Jupiter · growth", "Venus · appreciation", "Saturn · boundaries"][calendar.component(.weekday, from: date) - 1]
    }
}

extension EnvironmentValues {
    @Entry var clock = DayClock()
}

extension Color {
    static let obsidian = Color(rgb: 0x151019)
    static let amethyst = Color(rgb: 0x35213F)
    static let emerald = Color(rgb: 0x163D32)
    static let antique = Color(rgb: 0xCBA76A)
    static let ivory = Color(rgb: 0xF0E4D1)

    private init(rgb: Int) {
        self.init(red: Double(rgb >> 16) / 255, green: Double((rgb >> 8) & 255) / 255,
                  blue: Double(rgb & 255) / 255)
    }
}

struct Panel<Content: View>: View {
    var tone: Color = .amethyst
    @ViewBuilder var content: () -> Content
    var body: some View {
        VStack(alignment: .leading, spacing: 16, content: content)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(22)
            .background(tone.gradient, in: RoundedRectangle(cornerRadius: 24))
            .overlay(RoundedRectangle(cornerRadius: 24).stroke(Color.antique.opacity(0.35)))
    }
}

struct Page<Content: View>: View {
    let title: String
    @ViewBuilder var content: () -> Content

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Label("MATRIARCHY", systemImage: "moon.stars")
                    .font(.caption.bold()).tracking(3).foregroundStyle(Color.antique)
                Text(title).font(.system(.largeTitle, design: .serif))
                    .accessibilityAddTraits(.isHeader)
                content()
            }.frame(maxWidth: 640).padding(20).frame(maxWidth: .infinity)
        }
        .background(Color.obsidian.ignoresSafeArea())
        .foregroundStyle(Color.ivory)
        .scrollDismissesKeyboard(.interactively)
    }
}

@main
struct MatriarchyApp: App {
    @AppStorage("welcomed") private var welcomed = false
    @StateObject private var reminders = Reminders()
    private let store = try? ModelContainer(for: Note.self, configurations:
        ModelConfiguration(cloudKitDatabase: .none))

    var body: some Scene {
        WindowGroup {
            Group {
                if welcomed {
                    TabView {
                        NavigationStack { Today() }.tabItem { Label("Today", systemImage: "sunrise") }
                        NavigationStack { Library() }.tabItem { Label("Library", systemImage: "books.vertical") }
                        NavigationStack { Cosmos() }.tabItem { Label("Cosmos", systemImage: "moon") }
                        NavigationStack {
                            if let store {
                                Journal().modelContainer(store)
                            } else {
                                ContentUnavailableView("Journal unavailable", systemImage: "lock",
                                    description: Text("Check device storage and reopen the app."))
                            }
                        }.tabItem { Label("Journal", systemImage: "book.closed") }
                        NavigationStack { Profile(welcomed: $welcomed) }
                            .tabItem { Label("Profile", systemImage: "person") }
                    }
                } else {
                    Profile(welcomed: $welcomed)
                }
            }
            .environmentObject(reminders)
            .preferredColorScheme(.dark)
            .tint(Color.antique)
        }
    }
}
