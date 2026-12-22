import AppIntents
import MediaPlayer
import WidgetKit

/// Gives Apple Music a moment to react, then redraws the widget.
private func refreshWidgetSoon() async {
    try? await Task.sleep(nanoseconds: 700_000_000)
    WidgetCenter.shared.reloadAllTimelines()
}

/// AudioPlaybackIntent makes iOS run the action in the app's process, in the background.
struct PlayPauseIntent: AudioPlaybackIntent {
    static var title: LocalizedStringResource = "Play or pause"

    func perform() async throws -> some IntentResult {
        let player = MPMusicPlayerController.systemMusicPlayer
        if player.playbackState == .playing {
            player.pause()
        } else {
            player.play()
        }
        await refreshWidgetSoon()
        return .result()
    }
}

struct NextSongIntent: AudioPlaybackIntent {
    static var title: LocalizedStringResource = "Next song"

    func perform() async throws -> some IntentResult {
        MPMusicPlayerController.systemMusicPlayer.skipToNextItem()
        await refreshWidgetSoon()
        return .result()
    }
}

struct RefreshIntent: AppIntent {
    static var title: LocalizedStringResource = "Refresh"

    func perform() async throws -> some IntentResult {
        WidgetCenter.shared.reloadAllTimelines()
        return .result()
    }
}
