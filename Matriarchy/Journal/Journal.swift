import SwiftUI
import SwiftData

@Model
final class Note {
    @Attribute(.unique) var id: UUID
    var date: Date
    var intention: String
    var body: String

    init(date: Date, intention: String, body: String) {
        id = UUID()
        self.date = date
        self.intention = intention
        self.body = body
    }
}

struct Journal: View {
    @Environment(\.clock) private var clock
    @Environment(\.modelContext) private var context
    @Environment(\.scenePhase) private var phase
    @AppStorage("intention") private var intention = Intention.peace
    @Query(sort: \Note.date, order: .reverse) private var entries: [Note]
    @State private var draft = ""
    @State private var editing: Note?
    @State private var deleting: Note?
    @State private var failed = false

    private func commit() {
        do {
            try context.save()
            editing = nil
            draft = ""
        } catch {
            context.rollback()
            failed = true
        }
    }

    var body: some View {
        Page(title: "Sacred Journal") {
            Label("On this device · No app sync", systemImage: "lock")
            Panel {
                Text(editing?.intention.capitalized ?? intention.id.capitalized).font(.headline)
                if editing == nil { Text(intention.practice.prompt) }
                TextField("My intention and next step", text: $draft, axis: .vertical)
                    .lineLimit(4...12).textFieldStyle(.roundedBorder)
                Button(editing == nil ? "Save reflection" : "Save changes") {
                    if let editing {
                        editing.body = draft
                    } else {
                        context.insert(Note(date: clock.now(), intention: intention.id, body: draft))
                    }
                    commit()
                }.disabled(draft.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                if editing != nil {
                    Button("Cancel edit") {
                        editing = nil
                        draft = ""
                    }
                }
            }
            if entries.isEmpty { Text("Your first reflection will appear here.") }
            ForEach(entries) { note in
                Panel(tone: .emerald) {
                    Text(note.date, style: .date)
                    Text(note.intention.capitalized).font(.headline)
                    Text(note.body)
                    Button("Edit above") {
                        editing = note
                        draft = note.body
                    }.disabled(!draft.isEmpty || editing != nil)
                    Button("Delete", role: .destructive) { deleting = note }
                        .disabled(editing != nil || !draft.isEmpty)
                }
            }
        }
        .privacySensitive()
        .opacity(phase == .active ? 1 : 0)
        .confirmationDialog("Delete this reflection permanently?", isPresented: Binding(
            get: { deleting != nil }, set: { if !$0 { deleting = nil } }
        ), titleVisibility: .visible, presenting: deleting) { note in
            Button("Delete", role: .destructive) {
                context.delete(note)
                commit()
            }
        }
        .alert("Couldn’t save changes. Check device storage and try again.", isPresented: $failed) {
            Button("OK") {}
        }
    }
}
