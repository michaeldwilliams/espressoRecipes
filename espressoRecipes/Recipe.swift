import SwiftData

@Model
final class Recipe {
    var dose: Int
    var yield: Int
    var time: String
    var notes: String
    var favorite: Bool
    var bag: Bag?

    init(dose: Int = 0, yield: Int = 0, time: String = "", notes: String = "") {
        self.dose = dose
        self.yield = yield
        self.time = time
        self.notes = notes
        self.favorite = false
    }
}
