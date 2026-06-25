import SwiftUI
import SwiftData

@main
struct TrajectoryApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
        }
        .modelContainer(for: DailyCheckIn.self)
    }
}
