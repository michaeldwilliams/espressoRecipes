import SwiftUI
import SwiftData

@main
struct EspressoRecipesApp: App {
    var body: some Scene {
        WindowGroup {
            BagsView()
        }
        .modelContainer(for: [Bag.self, Recipe.self])
    }
}
