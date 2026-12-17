import SwiftUI

struct IntentionPicker: View {
    @AppStorage("intention") private var intention = Intention.peace
    var body: some View {
        Picker("Intention", selection: $intention) {
            ForEach(Intention.allCases) { Text($0.id.capitalized).tag($0) }
        }.pickerStyle(.menu)
    }
}

struct Today: View {
    @Environment(\.clock) private var clock
    @AppStorage("intention") private var intention = Intention.peace
    @AppStorage("interest") private var interest = "Psalms"

    var body: some View {
        Page(title: "Daily Alignment") {
            TimelineView(.everyMinute) { _ in
                let date = clock.now()
                Panel {
                    Text(date, format: .dateTime.weekday(.wide).month().day())
                    Text(clock.planet(date)).font(.system(.title2, design: .serif))
                    Text("Symbolic planetary day · Lunar data pending verification").font(.footnote)
                }
            }
            IntentionPicker()
            Text("Your focus · \(interest)").font(.headline)
            switch interest {
            case "Astrology": Text("How might today’s planetary theme support your intention?")
            case "Rituals": Text("Start with the practice. Notice what shifts in your attention.")
            default: Text("Read the Psalm in your own edition. Which image stays with you?")
            }
            PracticeCard(practice: intention.practice)
            Text(Practice.source).font(.footnote)
            Text("Open Journal to reflect privately. Manage your daily reminder in Profile.")
        }
    }
}
