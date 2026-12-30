#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

TARGET_DIR="${1:-$HOME/termux-flutter-wsl}"
if [ -d "$TARGET_DIR/.git" ]; then
  git -C "$TARGET_DIR" pull --ff-only
else
  git clone https://gitlab.com/aa22396584/termux-flutter-wsl "$TARGET_DIR"
fi

if [ -f "$TARGET_DIR/android/app/build.gradle" ]; then
  sed -i 's/applicationId[[:space:]]\+"[^"]*"/applicationId "com.codeforge.app"/g' "$TARGET_DIR/android/app/build.gradle"
fi
if [ -f "$TARGET_DIR/android/app/src/main/AndroidManifest.xml" ]; then
  sed -i 's/package="[^"]*"/package="com.codeforge.app"/g' "$TARGET_DIR/android/app/src/main/AndroidManifest.xml"
fi

echo "Repository ready at: $TARGET_DIR"
