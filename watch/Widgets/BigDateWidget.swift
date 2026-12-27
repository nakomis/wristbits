import SwiftUI
import WidgetKit
import WristbitsKit

struct BigDateEntry: TimelineEntry {
    let date: Date
}

struct BigDateProvider: TimelineProvider {
    func placeholder(in context: Context) -> BigDateEntry {
        BigDateEntry(date: .now)
    }

    func getSnapshot(in context: Context, completion: @escaping (BigDateEntry) -> Void) {
        completion(BigDateEntry(date: .now))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<BigDateEntry>) -> Void) {
        // A week of midnights, so a late refresh never leaves a stale date showing.
        let entries = BigDate.changes(from: .now, days: 7).map(BigDateEntry.init)
        let tomorrow = entries[1].date
        completion(Timeline(entries: entries, policy: .after(tomorrow)))
    }
}

struct BigDateWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "BigDate", provider: BigDateProvider()) { entry in
            BigDateView(date: BigDate(entry.date))
                // On tinted faces, take the face's accent colour so the date matches the time.
                .widgetAccentable()
                .containerBackground(.black, for: .widget)
        }
        .configurationDisplayName("Big Date")
        .description("The weekday above dd/mm, as large as it goes.")
        .supportedFamilies([.accessoryCircular])
    }
}
