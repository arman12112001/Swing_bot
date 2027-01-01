# Super Love Run for Android (APK)

Chan's game (the one in `docs/`) as an Android app. It runs full screen in landscape, works offline, and keeps her saved level, best score and mute setting. It is the same game as the website: nothing in `docs/` is changed; the game is copied into the app when it is built.

## Install it on her phone

1. On the phone, open the repo's **Releases** page and the newest **Super Love Run for Android** release, then tap **SuperLoveRun.apk** to download it.
2. Open the downloaded file. Android asks to allow installing apps from your browser (or Files app): allow it (only needed once), go back and tap **Install**.
3. Open **Super Love Run** from the app drawer.

**Updating:** install the newer APK the same way. It installs over the old one and keeps her progress (every version is signed with the same key, `love-run.jks`).

The phone's **Back** button pauses the game while playing, and closes the app otherwise.

## How it's built

Every time Chan's game (`docs/`, not `docs/hard/`) or this folder changes, GitHub builds the APK (`.github/workflows/chan-apk.yml`), installs it on an Android emulator, opens it and taps Start (failing if it crashes or the game reports an error), and puts the APK and two screenshots on the Releases page.

To build it yourself: install the Android SDK and Gradle 8.14, then run `gradle -p android assembleRelease`. The APK is `android/app/build/outputs/apk/release/app-release.apk`.

The signing key (`love-run.jks`, password `love-run-apk`) is in the repo so any build can install over the previous one. That's fine for a personal app that's installed directly; don't use this key for an app on the Play Store.
