#!/usr/bin/env sh
set -eu
if ! command -v gradle >/dev/null 2>&1; then
  echo "Gradle is not installed. Open this folder in Android Studio and use Build > Build Bundle(s) / APK(s) > Build APK(s)." >&2
  exit 1
fi
gradle assembleDebug
printf '\nAPK output: app/build/outputs/apk/debug/app-debug.apk\n'
