#!/usr/bin/env sh
# Small bootstrap launcher: fetches the official Gradle distribution if it is not cached.
set -eu
GRADLE_VERSION=8.13
CACHE_ROOT="${GRADLE_USER_HOME:-$HOME/.gradle}/xo-bootstrap"
GRADLE_DIR="$CACHE_ROOT/gradle-$GRADLE_VERSION"

if [ ! -x "$GRADLE_DIR/bin/gradle" ]; then
  mkdir -p "$CACHE_ROOT"
  ARCHIVE="$CACHE_ROOT/gradle-$GRADLE_VERSION-bin.zip"
  URL="https://services.gradle.org/distributions/gradle-$GRADLE_VERSION-bin.zip"
  echo "Downloading Gradle $GRADLE_VERSION..."
  if command -v curl >/dev/null 2>&1; then
    curl -fL --retry 2 "$URL" -o "$ARCHIVE"
  elif command -v wget >/dev/null 2>&1; then
    wget -O "$ARCHIVE" "$URL"
  else
    echo "Install curl or wget to download Gradle $GRADLE_VERSION." >&2
    exit 1
  fi
  unzip -q -o "$ARCHIVE" -d "$CACHE_ROOT"
  rm -f "$ARCHIVE"
fi

exec "$GRADLE_DIR/bin/gradle" "$@"
