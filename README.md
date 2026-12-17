# XO Neon Protocol — Android project

This project wraps the existing Tic-Tac-Toe website in a small Android WebView app.
The original HTML, CSS and JavaScript are bundled at `app/src/main/assets/index.html`,
so the game works offline and does not need an internet connection after installation.

## Project details

- App name: **XO Neon Protocol**
- Application ID: `com.neonprotocol.xotictactoe`
- Minimum Android version: Android 6.0 (API 23)
- Compile / target SDK: API 36
- Android Gradle Plugin: 8.13.2
- Gradle: 8.13
- Java: 17
- No network permission and no third-party runtime libraries

## Build an installable debug APK

1. Install Android Studio (a version that supports Android Gradle Plugin 8.13) on a computer.
2. Open this project folder (`xo-android`) in Android Studio.
3. Allow Gradle sync to finish. Android Studio may ask to install Android SDK Platform 36 and Build Tools.
4. Select **Build → Build Bundle(s) / APK(s) → Build APK(s)**.
5. When the build completes, choose **Locate** in the notification.

The debug APK will be generated at:

`app/build/outputs/apk/debug/app-debug.apk`

Copy that APK to your Android phone and open it to install. Android may ask you to allow your file manager to install unknown apps.

## Command-line build

On Linux or macOS, from this project folder:

```bash
./gradlew assembleDebug
```

On Windows:

```bat
gradlew.bat assembleDebug
```

The included bootstrap script downloads the official Gradle 8.13 distribution the first time it is run. You still need Android SDK Platform 36, Android Build Tools and JDK 17 installed (Android Studio can install the SDK components). The APK is written to `app/build/outputs/apk/debug/`.

## Notes

- This is an Android WebView wrapper, not a browser shortcut. It has its own app icon and launches as a standalone app.
- The game assets are local; no internet permission is requested.
- The WebView is configured to block non-local navigation and external file access.
- Android 15 and newer use edge-to-edge layout with system-bar insets applied to the WebView.
- The debug APK is suitable for personal installation and testing. For Play Store publication or wider distribution, create a signed release APK with your own signing key in Android Studio.
