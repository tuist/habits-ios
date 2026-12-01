import SwiftUI

struct Habit: Identifiable, Hashable {
    let id: String
    let name: String
    let detail: String
    let symbol: String
    let tint: Color
    var isDoneToday: Bool
}

enum Streak {
    /// Consecutive days with at least one habit done, ending today.
    /// A day that isn't over yet doesn't break the streak, so when nothing is
    /// done today the streak counts back from yesterday.
    static func current(activeDays: Set<Date>, today: Date, calendar: Calendar = .current) -> Int {
        let days = Set(activeDays.map { calendar.startOfDay(for: $0) })
        var day = calendar.startOfDay(for: today)
        if !days.contains(day) {
            day = calendar.date(byAdding: .day, value: -1, to: day)!
        }
        var count = 0
        while days.contains(day) {
            count += 1
            day = calendar.date(byAdding: .day, value: -1, to: day)!
        }
        return count
    }
}
