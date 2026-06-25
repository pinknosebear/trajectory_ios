import Foundation

// Sample data ported verbatim from the Figma "Design Trajectory" mock
// (mockData.ts). This is what the MockMetricProvider serves in Phase 1; in a
// later phase a HealthKitMetricProvider will produce the same `Metric` shape
// from real Apple Health / Withings data.

enum SampleData {
    nonisolated static let metrics: [Metric] = [
        Metric(
            id: "glucose",
            label: "Avg Glucose",
            unit: "mg/dL",
            displayValue: "119",
            rawValue: 119,
            direction: .steady,
            isGoodNews: true,
            note: "Holding steady within normal day-to-day variation (29 days)",
            days: 29,
            hasData: true,
            sparklineValues: [121, 118, 122, 119, 117, 120, 121, 118, 116, 119, 122, 120, 118, 119, 121, 117, 120, 119, 118, 122, 120, 118, 121, 119, 120, 118, 119, 121, 119, 119],
            bandNoise: 4,
            detailNote: "Holding comfortably steady — no meaningful change over 29 days.",
            whatItMeans: "This is a 30-day rolling average — not a single reading. Your CGM generates hundreds of data points each day; this number distills all of them into a clear picture of where things genuinely stand, filtering out the natural swings from meals, exercise, and sleep.",
            correlations: [
                Correlation(text: "On weeks you walked more, your glucose ran lower.", confident: true),
            ]
        ),
        Metric(
            id: "time-in-range",
            label: "Time in Range",
            unit: "%",
            displayValue: "74",
            rawValue: 74,
            direction: .rising,
            isGoodNews: true,
            note: "Gradually improving — more time in target range (29 days)",
            days: 29,
            hasData: true,
            sparklineValues: [68, 71, 69, 72, 70, 73, 71, 74, 72, 74, 73, 75, 73, 74, 75, 73, 76, 74, 75, 76, 74, 75, 76, 75, 74, 76, 75, 74, 76, 74],
            bandNoise: 3,
            detailNote: "Genuinely improving — more hours in your target glucose range, over 29 days.",
            whatItMeans: "Time in Range measures what percentage of each day your glucose stays between 70 and 180 mg/dL — the range where your body runs best. 74% means about 17.8 hours of every day are spent in that zone. The trend matters more than any single day.",
            correlations: [
                Correlation(text: "On dinner-walk days, your overnight time in range is higher.", confident: true),
                Correlation(text: "Sleep duration and time in range: not enough data yet — 6 of 10 weeks.", confident: false, daysRemaining: 4),
            ]
        ),
        Metric(
            id: "weight",
            label: "Weight",
            unit: "lb",
            displayValue: "185.5",
            rawValue: 185.5,
            direction: .easingDown,
            isGoodNews: true,
            note: "Genuinely easing down beyond daily noise (29 days)",
            days: 29,
            hasData: true,
            sparklineValues: [187.8, 187.5, 188.1, 187.9, 187.4, 187.6, 187.2, 187.0, 187.3, 186.8, 187.1, 186.9, 186.7, 186.5, 186.8, 186.4, 186.2, 186.5, 186.1, 186.3, 186.0, 185.8, 186.1, 185.9, 185.7, 185.5, 185.8, 185.6, 185.4, 185.5],
            bandNoise: 0.9,
            detailNote: "Genuinely easing down beyond daily noise, over 29 days.",
            whatItMeans: "This is a 30-day rolling average — not what the scale said this morning. Daily weight can swing 1–3 lb from water, food, and time of day. This number filters all that out, so you see only what's actually changing over time. A slow, steady ease is the best kind.",
            correlations: [
                Correlation(text: "On weeks you walked more, your weight held lower.", confident: true),
                Correlation(text: "Sleep and weight: still building enough data — 8 of 10 weeks.", confident: false, daysRemaining: 2),
            ]
        ),
        Metric(
            id: "visceral-fat",
            label: "Visceral Fat",
            unit: "",
            displayValue: "—",
            rawValue: 0,
            direction: .noData,
            isGoodNews: true,
            note: "Keep syncing your Withings scale — needs 14 measurements",
            days: 0,
            hasData: false,
            sparklineValues: [],
            bandNoise: 0,
            detailNote: "Not enough data yet.",
            whatItMeans: "Visceral fat is the fat around your abdominal organs — a more meaningful measure for metabolic health than total weight. Your Withings scale estimates this with each weigh-in. We'll show you a trend once we have at least 14 measurements.",
            correlations: []
        ),
        Metric(
            id: "steps",
            label: "Steps",
            unit: "avg/day",
            displayValue: "8,050",
            rawValue: 8050,
            direction: .rising,
            isGoodNews: true,
            note: "Your activity has been building steadily (23 days)",
            days: 23,
            hasData: true,
            sparklineValues: [7100, 7050, 7200, 6900, 7300, 7100, 7250, 7400, 7200, 7350, 7500, 7300, 7450, 7600, 7400, 7550, 7700, 7500, 7650, 7800, 7600, 7750, 7900, 7700, 7850, 8000, 7800, 7950, 8100, 8050],
            bandNoise: 350,
            detailNote: "Gradually rising — your daily movement has been building for 23 days.",
            whatItMeans: "This is your 30-day rolling daily step average from Apple Watch. Individual days vary a lot based on schedule and weather, so the trend line tells a much truer story than any single day.",
            correlations: [
                Correlation(text: "On higher-step weeks, your glucose ran about 6% lower.", confident: true),
                Correlation(text: "Steps and sleep quality: a signal is forming — 7 of 10 weeks in.", confident: false, daysRemaining: 3),
            ]
        ),
        Metric(
            id: "sleep",
            label: "Sleep",
            unit: "hrs",
            displayValue: "7.2",
            rawValue: 7.2,
            direction: .steady,
            isGoodNews: true,
            note: "Consistent sleep pattern — holding steady (29 days)",
            days: 29,
            hasData: true,
            sparklineValues: [7.1, 7.3, 6.9, 7.2, 7.4, 7.0, 7.2, 7.5, 7.1, 7.3, 6.8, 7.2, 7.4, 7.1, 7.3, 6.9, 7.2, 7.0, 7.3, 7.4, 7.1, 7.2, 6.9, 7.3, 7.1, 7.4, 7.2, 7.0, 7.3, 7.2],
            bandNoise: 0.4,
            detailNote: "Holding steady — consistent sleep pattern over 29 days.",
            whatItMeans: "This is your nightly sleep duration smoothed over 30 days, from Apple Watch. A steady number here is good: it means your sleep rhythm is consistent. Individual nights vary; the trend is what matters.",
            correlations: [
                Correlation(text: "On nights you slept over 7 hrs, your next-day glucose ran a bit lower.", confident: true),
            ]
        ),
        Metric(
            id: "hrv",
            label: "HRV",
            unit: "ms",
            displayValue: "42",
            rawValue: 42,
            direction: .steady,
            isGoodNews: true,
            note: "Heart rate variability is stable — a healthy sign (29 days)",
            days: 29,
            hasData: true,
            sparklineValues: [41, 43, 40, 42, 44, 41, 43, 42, 40, 43, 41, 44, 42, 41, 43, 40, 42, 44, 41, 43, 42, 40, 43, 41, 44, 42, 43, 41, 42, 43],
            bandNoise: 3,
            detailNote: "Holding stable — your nervous system recovery is consistent (29 days).",
            whatItMeans: "Heart rate variability (HRV) measures the tiny variation in timing between heartbeats. Higher and stable HRV generally reflects better cardiovascular fitness and stress recovery. Apple Watch measures this while you sleep.",
            correlations: [
                Correlation(text: "On higher-step weeks, your HRV tends to be slightly higher.", confident: true),
            ]
        ),
    ]
}
