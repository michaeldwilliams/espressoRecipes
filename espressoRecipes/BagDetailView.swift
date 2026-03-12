import SwiftUI
import SwiftData

struct BagDetailView: View {
    @Environment(\.modelContext) private var modelContext
    @Bindable var bag: Bag
    let color: Color

    @State private var showingAddRecipe = false

    private var sortedRecipes: [Recipe] {
        bag.recipes.sorted { $0.dose < $1.dose }
    }

    var body: some View {
        List {
            Section {
                BagHeaderView(bag: bag, color: color)
            }

            Section("Recipes") {
                if bag.recipes.isEmpty {
                    ContentUnavailableView(
                        "No Recipes",
                        systemImage: "list.bullet.clipboard",
                        description: Text("Tap + to add your first recipe for this bag.")
                    )
                } else {
                    ForEach(sortedRecipes) { recipe in
                        RecipeRowView(recipe: recipe)
                    }
                    .onDelete { indices in
                        let toDelete = indices.map { sortedRecipes[$0] }
                        toDelete.forEach { modelContext.delete($0) }
                    }
                }
            }
        }
        .navigationTitle(bag.name)
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button("Add Recipe", systemImage: "plus") {
                    showingAddRecipe = true
                }
            }
        }
        .sheet(isPresented: $showingAddRecipe) {
            AddRecipeView(bag: bag)
        }
    }
}

private struct BagHeaderView: View {
    let bag: Bag
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(bag.roaster)
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.85))
                    Text(bag.name)
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundStyle(.white)
                }
                Spacer()
                if bag.weight > 0 {
                    Text("\(bag.weight)g")
                        .font(.headline)
                        .foregroundStyle(.white)
                }
            }

            if !bag.roast.isEmpty {
                Label(bag.roast, systemImage: "flame")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.9))
            }

            if !bag.tastingNotes.isEmpty {
                Text(bag.tastingNotes)
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.85))
                    .italic()
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(color)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .listRowInsets(EdgeInsets())
        .listRowBackground(Color.clear)
    }
}

private struct RecipeRowView: View {
    @Environment(\.modelContext) private var modelContext
    @Bindable var recipe: Recipe

    var body: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 16) {
                    LabeledValue(label: "Dose", value: "\(recipe.dose)g")
                    LabeledValue(label: "Yield", value: "\(recipe.yield)g")
                    LabeledValue(label: "Time", value: recipe.time)
                }
                if !recipe.notes.isEmpty {
                    Text(recipe.notes)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            Spacer()
            Button {
                recipe.favorite.toggle()
            } label: {
                Image(systemName: recipe.favorite ? "star.fill" : "star")
                    .foregroundStyle(recipe.favorite ? .yellow : .secondary)
            }
            .buttonStyle(.plain)
        }
        .padding(.vertical, 4)
    }
}

private struct LabeledValue: View {
    let label: String
    let value: String

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(label)
                .font(.caption2)
                .foregroundStyle(.secondary)
                .textCase(.uppercase)
            Text(value)
                .font(.subheadline)
                .fontWeight(.medium)
        }
    }
}
