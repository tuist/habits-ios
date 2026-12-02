import SwiftUI

struct HomeView: View {
    @Bindable var store: HabitStore

    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(store.habits) { habit in
                        HabitRow(habit: habit) { store.toggle(habit) }
                    }
                } header: {
                    HStack {
                        Text(store.today, format: .dateTime.weekday(.wide).month().day())
                        Spacer()
                        if store.streak > 0 {
                            StreakBadge(days: store.streak)
                        }
                    }
                } footer: {
                    Text("\(store.doneCount) of \(store.habits.count) done")
                }
            }
            .navigationTitle("Today")
        }
    }
}

struct StreakBadge: View {
    let days: Int

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: "flame.fill")
            Text("\(days) \(days == 1 ? "day" : "days")")
                .contentTransition(.numericText(value: Double(days)))
        }
        .font(.subheadline.bold())
        .monospacedDigit()
        .foregroundStyle(.orange)
        .textCase(nil)
        .padding(.horizontal, 10)
        .padding(.vertical, 4)
        .background(.orange.opacity(0.15), in: .capsule)
        .animation(.snappy, value: days)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(days)-day streak")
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
