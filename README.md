# CD Player widget (test 0.1)

A small iPhone app with a Home Screen widget. It shows the song that is playing in the Apple Music app, with play/pause and next buttons. Everything is read on the iPhone: no account, no token, no server.

This version tests 3 things before the real design is added:

1. The app can read the current song.
2. The widget can read it too.
3. The buttons in the widget control Apple Music.

## Build

Every push to `main` builds the app on GitHub Actions. Open **Actions**, choose the last run, and download **CDPlayer-ipa** at the bottom of the page. Unzip it to get `CDPlayer.ipa`.

## Install

1. Send `CDPlayer.ipa` to the iPhone.
2. In AltStore, open **My Apps**, tap **+** and choose the file.
3. Open **CD Player** and allow access to Apple Music.
4. Add the **CD Player** widget (medium size) to the Home Screen.

With a free Apple ID the app expires after 7 days, unless AltStore refreshes it.

## Files

| Path | What it holds |
| --- | --- |
| `App/` | The app's screen |
| `Widget/` | The Home Screen widget |
| `Shared/` | Reading the song, and the button actions |
| `project.yml` | The project settings, read by XcodeGen |
| `.github/workflows/build.yml` | The build on GitHub |
