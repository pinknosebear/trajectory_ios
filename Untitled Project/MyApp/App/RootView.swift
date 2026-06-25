`import SwiftUI
import SwiftData

/// Root tab bar. Today / Coach / Connect are flat scrolls; Trends owns a
/// navigation stack so it can drill into a metric's detail screen.
struct RootView: View {
    @State private var store = TrajectoryStore()

    var body: some View {
        TabView {
            Tab("Today", systemImage: "sun.max") {
                TodayScreen()
            }
            Tab("Trends", systemImage: "chart.line.uptrend.xyaxis") {
                TrendsScreen()
            }
            Tab("Coach", systemImage: "message") {
                CoachScreen()
            }
            Tab("Connect", systemImage: "link") {
                ConnectScreen()
            }
        }
        .tint(Palette.accent)
        .environment(store)
        .preferredColorScheme(.light) // the design is a fixed warm/light theme
        .task { await store.load() }
    }
}

#Preview {
    RootView()
        .modelContainer(for: DailyCheckIn.self, inMemory: true)
}
