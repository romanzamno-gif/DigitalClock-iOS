import WidgetKit
import SwiftUI

struct ClockEntry: TimelineEntry {
    let date: Date
}

struct ClockProvider: TimelineProvider {
    func placeholder(in context: Context) -> ClockEntry {
        ClockEntry(date: .now)
    }

    func getSnapshot(in context: Context, completion: @escaping (ClockEntry) -> Void) {
        completion(ClockEntry(date: .now))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<ClockEntry>) -> Void) {
        let now = Date()
        let nextMinute = Calendar.current.nextDate(
            after: now,
            matching: DateComponents(second: 0),
            matchingPolicy: .nextTime
        ) ?? now.addingTimeInterval(60)

        completion(
            Timeline(
                entries: [ClockEntry(date: now)],
                policy: .after(nextMinute)
            )
        )
    }
}

struct DigitalClockWidgetView: View {
    @Environment(\.colorScheme) private var colorScheme
    let entry: ClockEntry

    private var digitColor: Color {
        colorScheme == .dark ? .white : .black
    }

    private var timeText: String {
        entry.date.formatted(
            Date.FormatStyle(date: .omitted, time: .shortened)
                .locale(.current)
        )
    }

    var body: some View {
        GeometryReader { proxy in
            let availableWidth = proxy.size.width
            let availableHeight = proxy.size.height

            VStack(spacing: 0) {
                Spacer(minLength: 0)
                HStack(spacing: max(2, availableWidth * 0.018)) {
                    ForEach(Array(timeText.enumerated()), id: \.offset) { _, character in
                        if let digit = character.wholeNumberValue {
                            SevenSegmentDigit(value: digit, color: digitColor)
                                .frame(maxWidth: .infinity)
                        } else if character == ":" {
                            ColonMark(color: digitColor)
                                .frame(width: availableWidth * 0.055)
                        } else {
                            Text(String(character))
                                .font(.system(
                                    size: max(8, availableHeight * 0.13),
                                    weight: .semibold,
                                    design: .rounded
                                ))
                                .foregroundStyle(digitColor)
                                .fixedSize()
                        }
                    }
                }
                .frame(maxWidth: .infinity)
                Spacer(minLength: 0)
            }
            .padding(.horizontal, availableWidth * 0.055)
            .padding(.vertical, availableHeight * 0.12)
        }
        .containerBackground(.clear, for: .widget)
    }
}

private struct SevenSegmentDigit: View {
    let value: Int
    let color: Color

    // Segment order: top, upper-right, lower-right, bottom,
    // lower-left, upper-left, middle.
    private let patterns: [[Bool]] = [
        [true, true, true, true, true, true, false],  // 0
        [false, true, true, false, false, false, false], // 1
        [true, true, false, true, true, false, true],  // 2
        [true, true, true, true, false, false, true],  // 3
        [false, true, true, false, false, true, true], // 4
        [true, false, true, true, false, true, true],  // 5
        [true, false, true, true, true, true, true],   // 6
        [true, true, true, false, false, false, false], // 7
        [true, true, true, true, true, true, true],    // 8
        [true, true, true, true, false, true, true]    // 9
    ]

    var body: some View {
        GeometryReader { geometry in
            let width = geometry.size.width
            let height = geometry.size.height
            let thickness = max(2, min(width * 0.13, height * 0.075))
            let active = patterns[value]

            ZStack {
                segment(active[0]).frame(width: width * 0.62, height: thickness).offset(y: -height * 0.43)
                segment(active[1]).frame(width: thickness, height: height * 0.37).offset(x: width * 0.36, y: -height * 0.215)
                segment(active[2]).frame(width: thickness, height: height * 0.37).offset(x: width * 0.36, y: height * 0.215)
                segment(active[3]).frame(width: width * 0.62, height: thickness).offset(y: height * 0.43)
                segment(active[4]).frame(width: thickness, height: height * 0.37).offset(x: -width * 0.36, y: height * 0.215)
                segment(active[5]).frame(width: thickness, height: height * 0.37).offset(x: -width * 0.36, y: -height * 0.215)
                segment(active[6]).frame(width: width * 0.62, height: thickness)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .aspectRatio(0.62, contentMode: .fit)
    }

    private func segment(_ isOn: Bool) -> some View {
        RoundedRectangle(cornerRadius: 2)
            .fill(isOn ? color : color.opacity(0.045))
    }
}

private struct ColonMark: View {
    let color: Color

    var body: some View {
        GeometryReader { geometry in
            VStack(spacing: geometry.size.height * 0.22) {
                Circle()
                    .fill(color)
                    .frame(width: geometry.size.width * 0.55)
                Circle()
                    .fill(color)
                    .frame(width: geometry.size.width * 0.55)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}

@main
struct DigitalClockWidget: Widget {
    let kind = "DigitalClockWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: ClockProvider()) { entry in
            DigitalClockWidgetView(entry: entry)
        }
        .configurationDisplayName("Digital Clock")
        .description("A minimal transparent digital clock for your Home Screen.")
        .supportedFamilies([.systemSmall, .systemMedium, .systemLarge])
    }
}
