import SwiftData

@Model
final class Bag {
    var roaster: String
    var name: String
    var weight: Int
    var tastingNotes: String
    var roast: String
    @Relationship(deleteRule: .cascade) var recipes: [Recipe] = []

    init(
        roaster: String = "",
        name: String = "",
        weight: Int = 0,
        tastingNotes: String = "",
        roast: String = ""
    ) {
        self.roaster = roaster
        self.name = name
        self.weight = weight
        self.tastingNotes = tastingNotes
        self.roast = roast
    }
}
