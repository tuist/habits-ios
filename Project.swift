import ProjectDescription

let project = Project(
    name: "Habits",
    targets: [
        .target(
            name: "Habits",
            destinations: .iOS,
            product: .app,
            bundleId: "dev.tuist.habits",
            deploymentTargets: .iOS("18.0"),
            infoPlist: .extendingDefault(with: ["UILaunchScreen": [:]]),
            sources: ["Habits/Sources/**"]
        ),
        .target(
            name: "HabitsTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "dev.tuist.habits.tests",
            deploymentTargets: .iOS("18.0"),
            sources: ["Habits/Tests/**"],
            dependencies: [.target(name: "Habits")]
        ),
    ]
)
