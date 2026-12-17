import SwiftUI

struct Cosmos: View {
    @Environment(\.clock) private var clock
    @State private var selection: Date?

    var body: some View {
        Page(title: "Cosmic Wisdom") {
            DatePicker("Explore a day", selection: Binding(
                get: { selection ?? clock.now() }, set: { selection = $0 }
            ), displayedComponents: .date).datePickerStyle(.graphical)
            Panel {
                Text(clock.planet(selection ?? clock.now())).font(.title2)
                Text("Planetary days pair each weekday with a celestial symbol. Use the theme as a question, not a prediction.")
                Text("Which part of your day could use this quality?")
            }
            Label("Lunar calendar", systemImage: "moon.stars")
            Text("Phases and lunar events are unavailable until astronomical data is verified. No birth chart is calculated.")
        }
    }
}
