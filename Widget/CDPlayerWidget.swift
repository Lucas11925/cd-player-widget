import AppIntents
import SwiftUI
import WidgetKit

struct SongEntry: TimelineEntry {
    let date: Date
    let song: SongSnapshot
}

struct SongProvider: TimelineProvider {
    func placeholder(in context: Context) -> SongEntry {
        SongEntry(date: Date(), song: .sample)
    }

    func getSnapshot(in context: Context, completion: @escaping (SongEntry) -> Void) {
        completion(SongEntry(date: Date(), song: context.isPreview ? .sample : MusicReader.read()))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<SongEntry>) -> Void) {
        let now = Date()
        let entry = SongEntry(date: now, song: MusicReader.read())
        // iOS decides the real moment. This only asks for a new picture in 5 minutes.
        completion(Timeline(entries: [entry], policy: .after(now.addingTimeInterval(5 * 60))))
    }
}

struct CDPlayerWidgetView: View {
    let entry: SongEntry

    var body: some View {
        HStack(spacing: 12) {
            Group {
                if let artwork = entry.song.artwork {
                    Image(uiImage: artwork).resizable().scaledToFill()
                } else {
                    Image(systemName: "opticaldisc").resizable().scaledToFit().padding(20)
                }
            }
            .frame(width: 96, height: 96)
            .clipped()

            VStack(alignment: .leading, spacing: 4) {
                Text(entry.song.title).font(.headline).lineLimit(2)
                Text(entry.song.artist).font(.subheadline).lineLimit(1)
                HStack(spacing: 8) {
                    Button(intent: PlayPauseIntent()) {
                        Image(systemName: entry.song.isPlaying ? "pause.fill" : "play.fill")
                    }
                    Button(intent: NextSongIntent()) { Image(systemName: "forward.fill") }
                    Button(intent: RefreshIntent()) { Image(systemName: "arrow.clockwise") }
                }
                // Test details: when the widget was drawn, and what it could read.
                (Text(entry.date, style: .time) + Text(" · " + entry.song.note))
                    .font(.caption2).foregroundStyle(.secondary).lineLimit(1)
            }
            Spacer(minLength: 0)
        }
        .containerBackground(.background, for: .widget)
    }
}

struct CDPlayerWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "CDPlayerWidget", provider: SongProvider()) { entry in
            CDPlayerWidgetView(entry: entry)
        }
        .configurationDisplayName("CD Player")
        .description("The song that is playing in Apple Music.")
        .supportedFamilies([.systemMedium])
    }
}

@main
struct CDPlayerWidgetBundle: WidgetBundle {
    var body: some Widget {
        CDPlayerWidget()
    }
}
