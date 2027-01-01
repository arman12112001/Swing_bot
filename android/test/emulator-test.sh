#!/bin/bash
# Installs the APK on the Android emulator, opens the game, taps Start, and saves screenshots.
# Fails if the app crashes or the game reports a JavaScript error.
set -u
APK=android/app/build/outputs/apk/release/app-release.apk
OUT=android-test
mkdir -p "$OUT"
adb install -r "$APK" || exit 1
adb logcat -c
adb shell am start -W -n app.loverun.chan/.MainActivity || exit 1
sleep 30                                                   # the first WebView start is slow on the emulator
adb exec-out screencap -p > "$OUT/preview-title.png"
SIZE=$(adb shell wm size | grep -o '[0-9]*x[0-9]*' | tail -1); W=${SIZE%x*}; H=${SIZE#*x}
if [ "$W" -lt "$H" ]; then T=$W; W=$H; H=$T; fi            # the game runs in landscape
adb shell input tap $((W / 2)) $((H / 2))                 # tap anywhere on the title screen starts the game
sleep 8
adb exec-out screencap -p > "$OUT/preview-playing.png"
adb logcat -d > "$OUT/logcat-full.txt"
grep -iE "chromium|console|FATAL|AndroidRuntime|loverun" "$OUT/logcat-full.txt" > "$OUT/logcat.txt" || true
echo "----- app log -----"; cat "$OUT/logcat.txt" | tail -60
if grep -q "FATAL EXCEPTION" "$OUT/logcat.txt"; then echo "The app crashed"; exit 1; fi
if grep -E "CONSOLE.*appassets\.androidplatform\.net" "$OUT/logcat-full.txt" | grep -qiE "Uncaught|SyntaxError|TypeError|ReferenceError"; then echo "The game reported a JavaScript error"; exit 1; fi
if ! adb shell dumpsys activity activities | grep -q "app.loverun.chan/.MainActivity"; then echo "The game is not running"; exit 1; fi
echo "Emulator test passed"
