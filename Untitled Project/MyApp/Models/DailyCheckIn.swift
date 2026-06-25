import Foundation
import SwiftData

/// A lightweight, locally-persisted daily check-in (mood / energy / stress).
///
/// Per the design, this is "just for your own awareness — it never affects your
/// trends." We persist it with SwiftData so a rating survives app launches; a
/// later phase can layer richer history or CareKit on top of the same idea.
@Model
final class DailyCheckIn {
    /// Start-of-day for the entry, so there is one record per calendar day.
    var date: Date
    var mood: Int
    var energy: Int
    var stress: Int

    init(date: Date, mood: Int = 3, energy: Int = 3, stress: Int = 2) {
        self.date = date
        self.mood = mood
        self.energy = energy
        self.stress = stress
    }
}
