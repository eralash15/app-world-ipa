import WidgetKit
import SwiftUI

struct RelationshipEntry: TimelineEntry {
    let date: Date
    let days: Int
}

struct RelationshipProvider: TimelineProvider {
    func placeholder(in context: Context) -> RelationshipEntry {
        RelationshipEntry(date: .now, days: RelationshipDate.daysTogether())
    }

    func getSnapshot(in context: Context, completion: @escaping (RelationshipEntry) -> Void) {
        completion(RelationshipEntry(date: .now, days: RelationshipDate.daysTogether()))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<RelationshipEntry>) -> Void) {
        let now = Date()
        let entry = RelationshipEntry(date: now, days: RelationshipDate.daysTogether(asOf: now))
        let nextUpdate = Calendar.current.startOfDay(for: now).addingTimeInterval(60 * 60 * 24)
        completion(Timeline(entries: [entry], policy: .after(nextUpdate)))
    }
}

struct OurWorldWidgetView: View {
    let entry: RelationshipEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("OURWORLD")
                    .font(.system(size: 10, weight: .semibold, design: .rounded))
                    .tracking(2)
                Spacer()
                Image(systemName: "heart")
            }
            Spacer(minLength: 2)
            Text("\(entry.days)")
                .font(.system(size: 42, weight: .light, design: .rounded))
                .minimumScaleFactor(0.7)
                .lineLimit(1)
            Text("дней вместе")
                .font(.system(size: 14, weight: .medium, design: .rounded))
            Spacer(minLength: 2)
            Text("Матвей  ♡  Катя")
                .font(.system(size: 10, weight: .regular, design: .rounded))
                .foregroundStyle(.secondary)
        }
        .foregroundStyle(.white)
        .padding()
        .containerBackground(.black, for: .widget)
    }
}

@main
struct OurWorldWidget: Widget {
    let kind = "OurWorldRelationshipWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: RelationshipProvider()) { entry in
            OurWorldWidgetView(entry: entry)
        }
        .configurationDisplayName("Мы вместе")
        .description("Количество дней с 9 ноября 2026 года.")
        .supportedFamilies([.systemSmall, .systemMedium, .accessoryRectangular, .accessoryInline])
    }
}
