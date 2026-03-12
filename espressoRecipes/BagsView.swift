import SwiftUI
import SwiftData

struct BagsView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Bag.name) private var bags: [Bag]
    @State private var showingAddBag = false

    private let bagColors: [Color] = [
        .red, .blue, .mint, .orange, .brown, .green, .purple, .indigo
    ]
    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        NavigationStack {
            Group {
                if bags.isEmpty {
                    ContentUnavailableView(
                        "No Coffee Bags",
                        systemImage: "cup.and.saucer",
                        description: Text("Tap + to add your first bag.")
                    )
                } else {
                    ScrollView {
                        LazyVGrid(columns: columns, spacing: 12) {
                            ForEach(Array(bags.enumerated()), id: \.element.id) { index, bag in
                                NavigationLink {
                                    BagDetailView(
                                        bag: bag,
                                        color: bagColors[index % bagColors.count]
                                    )
                                } label: {
                                    BagCellView(
                                        bag: bag,
                                        color: bagColors[index % bagColors.count]
                                    )
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Espresso")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button("Add Bag", systemImage: "plus") {
                        showingAddBag = true
                    }
                }
            }
            .sheet(isPresented: $showingAddBag) {
                AddBagView()
            }
        }
    }
}

private struct BagCellView: View {
    let bag: Bag
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(bag.roaster)
                .font(.caption)
                .fontWeight(.medium)
                .foregroundStyle(.white.opacity(0.85))
                .lineLimit(1)
            Text(bag.name)
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundStyle(.white)
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)
        .padding(10)
        .aspectRatio(1, contentMode: .fit)
        .background(color)
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}
