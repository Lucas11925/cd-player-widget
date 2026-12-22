import MediaPlayer
import SwiftUI
import WidgetKit

@main
struct CDPlayerApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @Environment(\.scenePhase) private var scenePhase
    @State private var song = SongSnapshot.sample

    private let songChanged = NotificationCenter.default.publisher(for: .MPMusicPlayerControllerNowPlayingItemDidChange)
    private let stateChanged = NotificationCenter.default.publisher(for: .MPMusicPlayerControllerPlaybackStateDidChange)

    var body: some View {
        VStack(spacing: 16) {
            Text("CD Player test 0.1").font(.headline)

            Group {
                if let artwork = song.artwork {
                    Image(uiImage: artwork).resizable().scaledToFit()
                } else {
                    Image(systemName: "opticaldisc").resizable().scaledToFit().padding(48)
                }
            }
            .frame(width: 220, height: 220)
            .background(Color.gray.opacity(0.2))

            Text(song.title).font(.title2).bold().multilineTextAlignment(.center)
            Text(song.artist)
            Text(song.album).foregroundStyle(.secondary)

            HStack(spacing: 24) {
                Button(song.isPlaying ? "Pause" : "Play") {
                    let player = MPMusicPlayerController.systemMusicPlayer
                    if player.playbackState == .playing { player.pause() } else { player.play() }
                }
                Button("Next") { MPMusicPlayerController.systemMusicPlayer.skipToNextItem() }
                Button("Refresh") { update() }
            }
            .buttonStyle(.borderedProminent)

            Text(song.note).font(.footnote).foregroundStyle(.secondary)
        }
        .padding()
        .task { await start() }
        .onReceive(songChanged) { _ in update() }
        .onReceive(stateChanged) { _ in update() }
        .onChange(of: scenePhase) { _, phase in
            if phase == .active { update() }
        }
    }

    private func start() async {
        if MPMediaLibrary.authorizationStatus() == .notDetermined {
            await withCheckedContinuation { (done: CheckedContinuation<Void, Never>) in
                MPMediaLibrary.requestAuthorization { _ in done.resume() }
            }
        }
        MPMusicPlayerController.systemMusicPlayer.beginGeneratingPlaybackNotifications()
        update()
    }

    private func update() {
        song = MusicReader.read()
        WidgetCenter.shared.reloadAllTimelines()
    }
}
