import SwiftUI

struct CoachScreen: View {
    private let experimentDay = 4
    private let experimentTotal = 7
    private var experimentProgress: Double { Double(experimentDay) / Double(experimentTotal) }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                header

                Rectangle()
                    .fill(Color(hex: 0xE8E0D8))
                    .frame(height: 1)
                    .padding(.bottom, 24)

                activeExperiment
                whatWentWell
                whatToWatch
                questionForDoctor
                previousAdvice
            }
            .padding(.horizontal, 20)
            .padding(.top, 8)
            .padding(.bottom, 32)
        }
        .background(Palette.background)
    }

    // MARK: Header

    private var header: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("WEEKLY BRIEFING · \(Date.now.formatted(.dateTime.month(.wide).day()))".uppercased())
                .font(.caption)
                .fontWeight(.semibold)
                .tracking(0.9)
                .foregroundStyle(Palette.textTertiary)
                .padding(.bottom, 12)

            Text("Three weeks into your morning walks, your glucose is holding lower.")
                .font(.title)
                .foregroundStyle(Palette.ink)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.bottom, 16)

            Text("Here's your picture for the week. Nothing alarming — mostly good news, with one thing worth keeping an eye on.")
                .font(.subheadline)
                .foregroundStyle(Palette.textSecondary)
                .lineSpacing(3)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.bottom, 24)
        }
    }

    // MARK: Active experiment

    private var activeExperiment: some View {
        CoachSection(symbol: "testtube.2", tint: Palette.textTertiary, title: "Active experiment") {
            VStack(alignment: .leading, spacing: 12) {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 3) {
                        Text("Walk 10 min after dinner")
                            .font(.callout)
                            .fontWeight(.medium)
                            .foregroundStyle(Palette.ink)
                        Text("Day \(experimentDay) of \(experimentTotal)")
                            .font(.footnote)
                            .monospacedDigit()
                            .foregroundStyle(Palette.textSecondary)
                    }
                    Spacer()
                    Text("In progress")
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundStyle(Palette.good)
                        .padding(.horizontal, 9)
                        .padding(.vertical, 3)
                        .background(Palette.goodBg, in: .capsule)
                }

                BarProgress(value: experimentProgress)

                Text("Early signal: on walk days, your overnight glucose is running about 5% lower. Not conclusive yet — three more days will tell us more.")
                    .font(.subheadline)
                    .italic()
                    .foregroundStyle(Palette.textSecondary)
                    .lineSpacing(2)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 18)
            .frame(maxWidth: .infinity, alignment: .leading)
            .cardSurface()
        }
    }

    // MARK: What went well

    private var whatWentWell: some View {
        CoachSection(symbol: "checkmark.circle", tint: Palette.good, title: "What went well") {
            VStack(spacing: 8) {
                BulletCard("Morning walks are sticking. You've walked 6 of the last 7 days — that's consistent enough to start making a real difference.")
                BulletCard("Your glucose held below 125 every day this week. That's the best stretch in two months.")
                BulletCard("Weight has eased down 2.3 lb over the month, smoothly and without drama. Exactly the right pace.")
            }
        }
    }

    // MARK: What to watch

    private var whatToWatch: some View {
        CoachSection(symbol: "eye", tint: Palette.amber, title: "What to watch") {
            Text("Sleep has been nudging slightly lower this week — from 7.4 to about 6.8 hours. It's still within your normal range, and there's no cause for concern. Just worth noticing in case the pattern continues.")
                .font(.subheadline)
                .foregroundStyle(Palette.ink)
                .lineSpacing(2)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.horizontal, 18)
                .padding(.vertical, 14)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Palette.card, in: .rect(cornerRadius: 12))
                .overlay(alignment: .leading) {
                    Rectangle().fill(Palette.amber).frame(width: 3)
                }
                .clipShape(.rect(cornerRadius: 12))
                .shadow(color: Palette.ink.opacity(0.06), radius: 4, x: 0, y: 1)
        }
    }

    // MARK: Question for doctor

    private var questionForDoctor: some View {
        CoachSection(symbol: "questionmark.circle", tint: Palette.textTertiary, title: "A question for your doctor") {
            VStack(alignment: .leading, spacing: 8) {
                Text("\"My time in range has improved from 68% to 74% over the past month. Is that meaningful enough to revisit my targets?\"")
                    .font(.callout)
                    .italic()
                    .foregroundStyle(Palette.ink)
                    .lineSpacing(2)
                    .fixedSize(horizontal: false, vertical: true)
                Text("Six percentage points over 29 days is a real improvement — your doctor will know whether it changes anything for your care plan.")
                    .font(.footnote)
                    .foregroundStyle(Palette.textTertiary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .cardSurface()
        }
    }

    // MARK: Previous advice

    private var previousAdvice: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("FROM THREE WEEKS AGO")
                .font(.caption)
                .fontWeight(.semibold)
                .tracking(0.9)
                .foregroundStyle(Palette.textTertiary)
            Text("\"Try a 10-minute walk after dinner for one week and see how it feels.\" — You've now done it for three weeks. The data is starting to show why.")
                .font(.subheadline)
                .italic()
                .foregroundStyle(Palette.textSecondary)
                .lineSpacing(2)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Palette.mutedSurface, in: .rect(cornerRadius: 12))
        .padding(.top, 8)
    }
}

// MARK: - Building blocks

private struct CoachSection<Content: View>: View {
    let symbol: String
    let tint: Color
    let title: String
    @ViewBuilder var content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                Image(systemName: symbol)
                    .font(.system(size: 15, weight: .regular))
                    .foregroundStyle(tint)
                Text(title.uppercased())
                    .font(.caption)
                    .fontWeight(.semibold)
                    .tracking(0.9)
                    .foregroundStyle(Palette.textTertiary)
            }
            content
        }
        .padding(.bottom, 20)
    }
}

private struct BulletCard: View {
    let text: String
    init(_ text: String) { self.text = text }
    var body: some View {
        Text(text)
            .font(.subheadline)
            .foregroundStyle(Palette.ink)
            .lineSpacing(2)
            .fixedSize(horizontal: false, vertical: true)
            .padding(.horizontal, 18)
            .padding(.vertical, 14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .cardSurface()
    }
}

private struct BarProgress: View {
    let value: Double
    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule().fill(Palette.neutralBg)
                Capsule().fill(Palette.accent)
                    .frame(width: geo.size.width * min(1, max(0, value)))
            }
        }
        .frame(height: 6)
    }
}
