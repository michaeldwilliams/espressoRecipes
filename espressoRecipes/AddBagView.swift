import SwiftUI
import SwiftData

@Observable
private final class AddBagViewModel {
    var name = ""
    var roaster = ""
    var weight = ""
    var roast = ""
    var tastingNotes = ""

    var isValid: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty &&
        !roaster.trimmingCharacters(in: .whitespaces).isEmpty
    }

    func save(context: ModelContext) {
        let bag = Bag(
            roaster: roaster.trimmingCharacters(in: .whitespaces),
            name: name.trimmingCharacters(in: .whitespaces),
            weight: Int(weight) ?? 0,
            tastingNotes: tastingNotes.trimmingCharacters(in: .whitespaces),
            roast: roast.trimmingCharacters(in: .whitespaces)
        )
        context.insert(bag)
    }
}

struct AddBagView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel = AddBagViewModel()

    var body: some View {
        NavigationStack {
            Form {
                Section("Bag Info") {
                    TextField("Name", text: $viewModel.name)
                    TextField("Roaster", text: $viewModel.roaster)
                    TextField("Roast Level", text: $viewModel.roast)
                    TextField("Weight (g)", text: $viewModel.weight)
                        .keyboardType(.numberPad)
                }
                Section("Tasting Notes") {
                    TextField("e.g. chocolate, citrus, nutty…", text: $viewModel.tastingNotes, axis: .vertical)
                        .lineLimit(3...6)
                }
            }
            .navigationTitle("New Bag")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        viewModel.save(context: modelContext)
                        dismiss()
                    }
                    .disabled(!viewModel.isValid)
                }
            }
        }
    }
}
