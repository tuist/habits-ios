import Foundation
import Testing
@testable import Habits

struct StreakTests {
    let calendar: Calendar = {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: "UTC")!
        return calendar
    }()

    var today: Date { calendar.date(from: DateComponents(year: 2026, month: 11, day: 30, hour: 9))! }

    func daysAgo(_ offsets: Int...) -> Set<Date> {
        Set(offsets.map { calendar.date(byAdding: .day, value: -$0, to: today)! })
    }

    @Test func noActivityIsNoStreak() {
        #expect(Streak.current(activeDays: [], today: today, calendar: calendar) == 0)
    }

    @Test func countsConsecutiveDaysEndingToday() {
        #expect(Streak.current(activeDays: daysAgo(0, 1, 2), today: today, calendar: calendar) == 3)
    }

    @Test func todayNotDoneYetKeepsYesterdaysStreak() {
        #expect(Streak.current(activeDays: daysAgo(1, 2, 3, 4), today: today, calendar: calendar) == 4)
    }

    @Test func aMissedDayBreaksTheStreak() {
        #expect(Streak.current(activeDays: daysAgo(0, 1, 3, 4, 5), today: today, calendar: calendar) == 2)
    }

    @Test func missingYesterdayAndTodayIsNoStreak() {
        #expect(Streak.current(activeDays: daysAgo(2, 3), today: today, calendar: calendar) == 0)
    }

    @Test func severalTimesInOneDayCountOnce() {
        let later = calendar.date(byAdding: .hour, value: 5, to: today)!
        let days = daysAgo(0, 1).union([later])
        #expect(Streak.current(activeDays: days, today: today, calendar: calendar) == 2)
    }
}

struct HabitStoreTests {
    @Test func sampleHasATwelveDayStreak() {
        #expect(HabitStore.sample().streak == 12)
    }

    @Test func undoingEveryHabitTodayFallsBackToYesterday() {
        let store = HabitStore.sample()
        for habit in store.habits where habit.isDoneToday { store.toggle(habit) }
        #expect(store.doneCount == 0)
        #expect(store.streak == 11)
    }

    @Test func togglingAHabitMarksItDone() {
        let store = HabitStore.sample()
        let meditate = store.habits.first { $0.id == "meditate" }!
        store.toggle(meditate)
        #expect(store.habits.first { $0.id == "meditate" }!.isDoneToday)
        #expect(store.doneCount == 3)
    }
}
