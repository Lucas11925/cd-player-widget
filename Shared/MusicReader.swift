import MediaPlayer
import UIKit

/// What the Apple Music app is playing at one moment.
struct SongSnapshot {
    var title: String
    var artist: String
    var album: String
    var artwork: UIImage?
    var isPlaying: Bool
    var note: String

    static let sample = SongSnapshot(
        title: "Song title", artist: "Artist", album: "Album",
        artwork: nil, isPlaying: true, note: "Sample"
    )
}

/// Reads the system music player. Nothing leaves the iPhone.
enum MusicReader {
    static func read() -> SongSnapshot {
        let access = MPMediaLibrary.authorizationStatus()
        guard access == .authorized else {
            return SongSnapshot(
                title: "No access", artist: "Open the app and allow Apple Music", album: "",
                artwork: nil, isPlaying: false, note: "Access: \(name(of: access))"
            )
        }

        let player = MPMusicPlayerController.systemMusicPlayer
        guard let item = player.nowPlayingItem else {
            return SongSnapshot(
                title: "Nothing playing", artist: "Play a song in Apple Music", album: "",
                artwork: nil, isPlaying: false, note: "Access ok, no song found"
            )
        }

        return SongSnapshot(
            title: item.title ?? "Unknown title",
            artist: item.artist ?? "Unknown artist",
            album: item.albumTitle ?? "",
            artwork: item.artwork?.image(at: CGSize(width: 300, height: 300)),
            isPlaying: player.playbackState == .playing,
            note: "Access ok"
        )
    }

    private static func name(of status: MPMediaLibraryAuthorizationStatus) -> String {
        switch status {
        case .authorized: return "authorized"
        case .denied: return "denied"
        case .restricted: return "restricted"
        case .notDetermined: return "not asked yet"
        @unknown default: return "unknown"
        }
    }
}
