import Foundation
import Observation

@Observable
final class HabitStore {
    var habits: [Habit]
    /// Days before today on which at least one habit was done.
    var pastActiveDays: Set<Date>
    let calendar: Calendar
    let today: Date

    init(habits: [Habit], pastActiveDays: Set<Date>, today: Date = .now, calendar: Calendar = .current) {
        self.habits = habits
        self.pastActiveDays = pastActiveDays
        self.today = today
        self.calendar = calendar
    }

    var doneCount: Int { habits.filter(\.isDoneToday).count }

    var streak: Int {
        var days = pastActiveDays
        if doneCount > 0 { days.insert(today) }
        return Streak.current(activeDays: days, today: today, calendar: calendar)
    }

    func toggle(_ habit: Habit) {
        guard let index = habits.firstIndex(of: habit) else { return }
        habits[index].isDoneToday.toggle()
    }

    static func sample(today: Date = .now, calendar: Calendar = .current) -> HabitStore {
        let pastDays = (1...11).map { calendar.date(byAdding: .day, value: -$0, to: today)! }
        return HabitStore(
            habits: [
                Habit(id: "run", name: "Morning run", detail: "5 km", symbol: "figure.run", tint: .orange, isDoneToday: true),
                Habit(id: "read", name: "Read 20 pages", detail: "Dune, p. 214", symbol: "book.fill", tint: .blue, isDoneToday: true),
                Habit(id: "meditate", name: "Meditate", detail: "10 min", symbol: "leaf.fill", tint: .green, isDoneToday: false),
                Habit(id: "water", name: "Drink water", detail: "5 of 8 glasses", symbol: "drop.fill", tint: .cyan, isDoneToday: false),
            ],
            pastActiveDays: Set(pastDays),
            today: today,
            calendar: calendar
        )
    }
}
