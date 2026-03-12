import SwiftUI
import SwiftData

@Observable
private final class AddRecipeViewModel {
    var dose = ""
    var yield = ""
    var time = ""
    var notes = ""

    var isValid: Bool {
        Int(dose) != nil && Int(yield) != nil && !time.trimmingCharacters(in: .whitespaces).isEmpty
    }

    func save(bag: Bag, context: ModelContext) {
        let recipe = Recipe(
            dose: Int(dose) ?? 0,
            yield: Int(yield) ?? 0,
            time: time.trimmingCharacters(in: .whitespaces),
            notes: notes.trimmingCharacters(in: .whitespaces)
        )
        recipe.bag = bag
        bag.recipes.append(recipe)
        context.insert(recipe)
    }
}

struct AddRecipeView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    let bag: Bag
    @State private var viewModel = AddRecipeViewModel()

    var body: some View {
        NavigationStack {
            Form {
                Section("Measurements") {
                    TextField("Dose (g)", text: $viewModel.dose)
                        .keyboardType(.numberPad)
                    TextField("Yield (g)", text: $viewModel.yield)
                        .keyboardType(.numberPad)
                    TextField("Time (e.g. 28s)", text: $viewModel.time)
                }
                Section("Notes") {
                    TextField("Optional notes…", text: $viewModel.notes, axis: .vertical)
                        .lineLimit(3...6)
                }
            }
            .navigationTitle("New Recipe")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        viewModel.save(bag: bag, context: modelContext)
                        dismiss()
                    }
                    .disabled(!viewModel.isValid)
                }
            }
        }
    }
}
