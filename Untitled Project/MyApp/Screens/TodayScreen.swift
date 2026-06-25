import SwiftUI
import SwiftData

struct TodayScreen: View {
    @Environment(TrajectoryStore.self) private var store

    private var trendingWell: [Metric] {
        ["weight", "glucose", "steps"].compactMap { store.metric(id: $0) }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 28) {
                header
                summaryCard

                VStack(alignment: .leading, spacing: 12) {
                    SectionLabel("Trending well")
                    VStack(spacing: 10) {
                        ForEach(trendingWell) { metric in
                            TrendCard(metric: metric, showNote: false)
                        }
                    }
                }

                VStack(alignment: .leading, spacing: 12) {
                    SectionLabel("Worth a look")
                    worthALook
                }

                VStack(alignment: .leading, spacing: 12) {
                    SectionLabel("Daily check-in")
                    DailyCheckInCard()
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 8)
            .padding(.bottom, 32)
        }
        .background(Palette.background)
    }

    // MARK: Header

    private var header: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(Date.now.formatted(.dateTime.weekday(.wide)))
                .font(.subheadline)
                .foregroundStyle(Palette.textTertiary)
            Text(Date.now.formatted(.dateTime.month(.wide).day()))
                .font(.largeTitle)
                .foregroundStyle(Palette.ink)
        }
        .padding(.top, 8)
    }

    // MARK: Summary

    private var summaryCard: some View {
        HStack(spacing: 20) {
            ProgressRing(progress: 0.68, size: 76)
            VStack(alignment: .leading, spacing: 4) {
                Text("30-DAY PICTURE")
                    .font(.caption2)
                    .fontWeight(.medium)
                    .tracking(0.7)
                    .foregroundStyle(Palette.textTertiary)
                Text("You're on track")
                    .font(.title2)
                    .foregroundStyle(Palette.ink)
                Text("5 of 7 metrics trending well")
                    .font(.subheadline)
                    .foregroundStyle(Palette.steady)
            }
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }

    // MARK: Worth a look

    private var worthALook: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                Text("Sleep")
                    .font(.footnote)
                    .foregroundStyle(Palette.textSecondary)
                HStack(spacing: 4) {
                    Image(systemName: "arrow.left.arrow.right")
                        .font(.system(size: 9, weight: .semibold))
                    Text("Watch")
                        .font(.caption)
                        .fontWeight(.medium)
                }
                .foregroundStyle(Palette.amberInk)
                .padding(.horizontal, 8)
                .padding(.vertical, 2)
                .background(Palette.amberBg, in: .capsule)
            }

            HStack(alignment: .firstTextBaseline, spacing: 4) {
                Text("6.8")
                    .font(.title3)
                    .monospacedDigit()
                    .foregroundStyle(Palette.ink)
                Text("hrs")
                    .font(.subheadline)
                    .foregroundStyle(Palette.textSecondary)
            }

            Text("Nudging slightly lower this week. Still within your normal range — just worth keeping an eye on.")
                .font(.subheadline)
                .foregroundStyle(Palette.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Palette.card, in: .rect(cornerRadius: 12))
        .overlay(alignment: .leading) {
            Rectangle()
                .fill(Palette.amber)
                .frame(width: 3)
        }
        .clipShape(.rect(cornerRadius: 12))
        .shadow(color: Palette.ink.opacity(0.06), radius: 4, x: 0, y: 1)
    }
}

// MARK: - Daily check-in (SwiftData-backed)

private struct DailyCheckInCard: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \DailyCheckIn.date, order: .reverse) private var checkIns: [DailyCheckIn]
    @State private var entry: DailyCheckIn?

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("Just for your own awareness — this never affects your trends.")
                .font(.footnote)
                .foregroundStyle(Palette.textTertiary)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.top, 12)
                .padding(.bottom, 4)

            if let entry {
                CheckInDots(label: "Mood", value: binding(\.mood, on: entry))
                hairline
                CheckInDots(label: "Energy", value: binding(\.energy, on: entry))
                hairline
                CheckInDots(label: "Stress", value: binding(\.stress, on: entry))
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 8)
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
        .onAppear(perform: ensureTodayEntry)
    }

    private var hairline: some View {
        Rectangle().fill(Palette.divider).frame(height: 1)
    }

    private func ensureTodayEntry() {
        if let today = checkIns.first(where: { Calendar.current.isDateInToday($0.date) }) {
            entry = today
        } else {
            let new = DailyCheckIn(date: Calendar.current.startOfDay(for: .now))
            context.insert(new)
            entry = new
        }
    }

    private func binding(_ keyPath: ReferenceWritableKeyPath<DailyCheckIn, Int>,
                         on entry: DailyCheckIn) -> Binding<Int> {
        Binding(get: { entry[keyPath: keyPath] },
                set: { entry[keyPath: keyPath] = $0 })
    }
}
