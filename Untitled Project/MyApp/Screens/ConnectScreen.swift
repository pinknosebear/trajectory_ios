import SwiftUI

struct ConnectScreen: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                header

                SectionLabel("Data sources")
                    .padding(.bottom, 10)
                VStack(spacing: 10) {
                    ForEach(DataSource.all) { source in
                        SourceRow(source: source)
                    }
                }
                .padding(.bottom, 28)

                SectionLabel("Other options")
                    .padding(.bottom, 10)
                importFromFile
                    .padding(.bottom, 28)

                privacyNote
            }
            .padding(.horizontal, 20)
            .padding(.top, 8)
            .padding(.bottom, 40)
        }
        .background(Palette.background)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Your sources")
                .font(.system(size: 34, weight: .regular))
                .foregroundStyle(Palette.ink)
            Text("Trajectory reads from the health apps you already use. Your data never leaves your device.")
                .font(.subheadline)
                .foregroundStyle(Palette.textSecondary)
                .lineSpacing(2)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.bottom, 24)
    }

    private var importFromFile: some View {
        Button {
            // TODO: present a file importer (CSV / health export)
        } label: {
            HStack(spacing: 16) {
                IconTile(symbol: "square.and.arrow.up", tint: Palette.textSecondary)
                VStack(alignment: .leading, spacing: 3) {
                    Text("Import from a file")
                        .font(.callout)
                        .fontWeight(.medium)
                        .foregroundStyle(Palette.ink)
                    Text("Upload a CSV or export from another health app")
                        .font(.footnote)
                        .foregroundStyle(Palette.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer(minLength: 0)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 18)
            .frame(maxWidth: .infinity, alignment: .leading)
            .cardSurface()
        }
        .buttonStyle(.plain)
    }

    private var privacyNote: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: "lock.shield")
                .font(.system(size: 17, weight: .regular))
                .foregroundStyle(Palette.textSecondary)
            VStack(alignment: .leading, spacing: 4) {
                Text("Your data stays with you")
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundStyle(Palette.ink)
                Text("Trajectory reads your health data on-device and stores summaries only in your iCloud. We never see your raw numbers, and we don't sell or share anything. Ever.")
                    .font(.footnote)
                    .foregroundStyle(Palette.textSecondary)
                    .lineSpacing(2)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Palette.mutedSurface, in: .rect(cornerRadius: 12))
    }
}

// MARK: - Source model + row

private struct DataSource: Identifiable {
    let id: String
    let name: String
    let detail: String
    let symbol: String
    let isConnected: Bool

    static let all: [DataSource] = [
        DataSource(id: "apple-health", name: "Apple Health",
                   detail: "Steps, sleep, and heart rate variability. Read daily from your Apple Watch.",
                   symbol: "applewatch", isConnected: true),
        DataSource(id: "withings", name: "Withings Scale",
                   detail: "Weight and body composition. Syncs automatically over Wi-Fi after each weigh-in.",
                   symbol: "scalemass.fill", isConnected: true),
        DataSource(id: "cgm", name: "Glucose Monitor",
                   detail: "Continuous glucose readings. Passed through Apple Health — your monitor stays the source of truth.",
                   symbol: "sensor.tag.radiowaves.forward.fill", isConnected: true),
    ]
}

private struct SourceRow: View {
    let source: DataSource

    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            IconTile(symbol: source.symbol, tint: Palette.textSecondary)

            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(source.name)
                        .font(.callout)
                        .fontWeight(.medium)
                        .foregroundStyle(Palette.ink)
                    Spacer()
                    if source.isConnected {
                        connectedBadge
                    }
                }
                Text(source.detail)
                    .font(.footnote)
                    .foregroundStyle(Palette.textSecondary)
                    .lineSpacing(2)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }

    private var connectedBadge: some View {
        HStack(spacing: 5) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 12))
            Text("Connected")
                .font(.caption)
                .fontWeight(.medium)
        }
        .foregroundStyle(Palette.good)
        .padding(.horizontal, 9)
        .padding(.vertical, 3)
        .background(Palette.goodBg, in: .capsule)
    }
}

private struct IconTile: View {
    let symbol: String
    let tint: Color
    var body: some View {
        Image(systemName: symbol)
            .font(.system(size: 20, weight: .regular))
            .foregroundStyle(tint)
            .frame(width: 44, height: 44)
            .background(Palette.mutedSurface, in: .rect(cornerRadius: 10))
    }
}
