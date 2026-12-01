import SwiftUI

@main
struct HabitsApp: App {
    @State private var store = HabitStore.sample()

    var body: some Scene {
        WindowGroup {
            HomeView(store: store)
        }
    }
}
