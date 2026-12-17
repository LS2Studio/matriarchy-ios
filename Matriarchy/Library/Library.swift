import SwiftUI

enum Intention: String, CaseIterable, Identifiable {
    case abundance, love, protection, peace, confidence, purpose, release
    var id: String { rawValue }
    var practice: Practice { Practice.catalog.first { $0.intention == self }! }
}

struct Practice: Identifiable {
    let intention: Intention
    let psalm: Int
    let title: String
    let step: String
    let prompt: String
    var id: String { intention.id }
    static let attribution = "Original demo · Lexis Sapphire Studio · v1 · pending review"
    static let source = "Book of Psalms · Hebrew numbering · references only. Pairings are modern reflections."

    static let catalog = [
        Practice(intention: .abundance, psalm: 23, title: "An open hand",
                 step: "Open your palms. Name three resources you can draw on today.",
                 prompt: "What do I have enough of to share?"),
        Practice(intention: .love, psalm: 133, title: "A thread of care",
                 step: "Recall a moment of kindness. Send a note of thanks without expecting a reply.",
                 prompt: "When do I feel most at home with others?"),
        Practice(intention: .protection, psalm: 91, title: "A quiet threshold",
                 step: "Pause at a doorway. Rehearse a gentle no before crossing it.",
                 prompt: "Which boundary would give me room to breathe?"),
        Practice(intention: .peace, psalm: 4, title: "Evening stillness",
                 step: "Set your phone aside for one minute. Listen for the most distant sound.",
                 prompt: "What can wait until tomorrow?"),
        Practice(intention: .confidence, psalm: 27, title: "A steady voice",
                 step: "Rest your feet on the floor. Say one thing you are proud of aloud.",
                 prompt: "Where could I speak up today?"),
        Practice(intention: .purpose, psalm: 119, title: "One small light",
                 step: "Name a value. Reserve ten minutes for one action that reflects it.",
                 prompt: "How will I recognize progress?"),
        Practice(intention: .release, psalm: 55, title: "Unclench",
                 step: "Let your hands soften. Name one expectation you can put down.",
                 prompt: "What would I make space for?")
    ]
}

struct PracticeCard: View {
    let practice: Practice
    @AppStorage("favorites") private var favorites = ""
    private var saved: Bool { favorites.split(separator: ",").contains(Substring(practice.id)) }

    var body: some View {
        Panel(tone: .emerald) {
            Text("Psalm \(practice.psalm) · \(practice.id.capitalized)").foregroundStyle(Color.antique)
            Text(practice.title).font(.system(.title, design: .serif))
            Text(practice.step)
            Text(practice.prompt).italic()
            Button {
                var ids = Set(favorites.split(separator: ",").map(String.init))
                if saved { ids.remove(practice.id) } else { ids.insert(practice.id) }
                favorites = ids.sorted().joined(separator: ",")
            } label: {
                Label(saved ? "Remove favorite" : "Save practice", systemImage: saved ? "heart.fill" : "heart")
            }.frame(minHeight: 44).sensoryFeedback(.selection, trigger: saved)
            Text(Practice.attribution).font(.footnote)
        }
    }
}

struct Library: View {
    @State private var section = "Sacred 150"
    @State private var query = ""
    @AppStorage("favorites") private var favorites = ""
    private var matches: [Practice] {
        Practice.catalog.filter {
            (section != "Favorites" || favorites.split(separator: ",").contains(Substring($0.id))) &&
            (query.isEmpty || "Psalm \($0.psalm) \($0.title) \($0.id)".localizedCaseInsensitiveContains(query))
        }
    }

    var body: some View {
        Page(title: "Library") {
            Picker("Collection", selection: $section) {
                ForEach(["Sacred 150", "Grimoire", "Favorites", "Apothecary", "Ancestral Wisdom"], id: \.self) {
                    Text($0).tag($0)
                }
            }.pickerStyle(.menu)
            if section == "Apothecary" || section == "Ancestral Wisdom" {
                Text("Coming after safety, provenance and cultural review.")
            } else {
                Text("Preview · 7 of 150 references")
                Text(Practice.source).font(.footnote)
                TextField("Search number, intention or ritual", text: $query).textFieldStyle(.roundedBorder)
                if matches.isEmpty { Text("No practices here yet. Try another search or save a practice.") }
                ForEach(matches) { item in
                    if section == "Sacred 150" {
                        DisclosureGroup("Psalm \(item.psalm) · \(item.id.capitalized)") {
                            PracticeCard(practice: item)
                        }.padding(.vertical, 8)
                    } else {
                        PracticeCard(practice: item)
                    }
                }
            }
        }.onChange(of: section) { query = "" }
    }
}
