import SwiftUI

struct HomeView: View {
    @Bindable var store: HabitStore

    var body: some View {
        NavigationStack {
            List {
                Section {
                    StreakCard(streak: store.streak, isDoneToday: store.doneCount > 0)
                }
                Section {
                    ForEach(store.habits) { habit in
                        HabitRow(habit: habit) { store.toggle(habit) }
                    }
                } header: {
                    Text(store.today, format: .dateTime.weekday(.wide).month().day())
                } footer: {
                    Text("\(store.doneCount) of \(store.habits.count) done")
                }
            }
            .navigationTitle("Today")
        }
    }
}

struct StreakCard: View {
    let streak: Int
    let isDoneToday: Bool

    private var message: String {
        if isDoneToday { return "You're on a roll. See you tomorrow!" }
        if streak > 0 { return "Finish a habit today to keep it going." }
        return "Finish a habit today to start a streak."
    }

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: "flame.fill")
                .font(.system(size: 28))
                .foregroundStyle(streak > 0 ? .orange : .secondary)
                .symbolEffect(.bounce, value: streak)
                .frame(width: 52, height: 52)
                .background(.orange.opacity(streak > 0 ? 0.15 : 0.08), in: .circle)
            VStack(alignment: .leading, spacing: 2) {
                Text("\(streak)-day streak")
                    .font(.title2.bold())
                    .contentTransition(.numericText(value: Double(streak)))
                Text(message)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 6)
        .animation(.default, value: streak)
        .accessibilityElement(children: .combine)
    }
}

struct HabitRow: View {
    let habit: Habit
    let onToggle: () -> Void

    var body: some View {
        Button(action: onToggle) {
            HStack(spacing: 12) {
                Image(systemName: habit.symbol)
                    .foregroundStyle(.white)
                    .frame(width: 32, height: 32)
                    .background(habit.tint, in: .rect(cornerRadius: 8))
                VStack(alignment: .leading, spacing: 2) {
                    Text(habit.name).foregroundStyle(.primary)
                    Text(habit.detail).font(.caption).foregroundStyle(.secondary)
                }
                Spacer()
                Image(systemName: habit.isDoneToday ? "checkmark.circle.fill" : "circle")
                    .font(.title3)
                    .foregroundStyle(habit.isDoneToday ? .green : .secondary)
            }
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(habit.name), \(habit.isDoneToday ? "done" : "not done")")
    }
}

#Preview {
    HomeView(store: .sample())
}
