#!/bin/bash

# Exit on error
set -e

# Usage instructions
if [ -z "$1" ] || [ -z "$2" ]; then
  echo "Usage: ./scripts/rename.sh <package_name> <app_display_name>"
  echo "  Arg 1: package name (snake_case) — used in pubspec, imports, android, ios"
  echo "  Arg 2: app display name (human readable) — used in AndroidManifest, Info.plist"
  exit 1
fi

NEW_PKG="$1"
NEW_NAME="$2"

echo "Starting rename process..."
echo "New package name: $NEW_PKG"
echo "New app display name: $NEW_NAME"
echo "----------------------------------------"

# Helper function to run sed in-place compatibly on macOS and Linux
replace_in_file() {
  local search="$1"
  local replace="$2"
  local file="$3"

  if [ ! -f "$file" ]; then
    echo "  [Skipped] File not found: $file"
    return
  fi

  if [[ "$OSTYPE" == "darwin"* ]]; then
    sed -i '' "s|${search}|${replace}|g" "$file"
  else
    sed -i "s|${search}|${replace}|g" "$file"
  fi
  echo "  [Done] Updated $file"
}

# 1. Replace flutter_boilerplate -> new package name
echo "Replacing package name occurrences of 'flutter_boilerplate' with '$NEW_PKG'..."
replace_in_file "flutter_boilerplate" "$NEW_PKG" "pubspec.yaml"

# Replace package imports in all .dart files
echo "Updating package imports in .dart files..."
while read -r file; do
  if grep -q "package:flutter_boilerplate/" "$file"; then
    replace_in_file "package:flutter_boilerplate/" "package:${NEW_PKG}/" "$file"
  fi
done < <(find . -type f -name "*.dart" -not -path "*/.*" -not -path "*/build/*")

replace_in_file "flutter_boilerplate" "$NEW_PKG" "android/app/build.gradle"
replace_in_file "flutter_boilerplate" "$NEW_PKG" "android/app/src/main/AndroidManifest.xml"
replace_in_file "flutter_boilerplate" "$NEW_PKG" "ios/Runner.xcodeproj/project.pbxproj"
replace_in_file "flutter_boilerplate" "$NEW_PKG" "ios/Runner/Info.plist"

# 2. Replace app display name Flutter Boilerplate -> Arg 2
echo "Replacing app display name 'Flutter Boilerplate' with '$NEW_NAME'..."
replace_in_file "Flutter Boilerplate" "$NEW_NAME" "android/app/src/main/AndroidManifest.xml"
replace_in_file "Flutter Boilerplate" "$NEW_NAME" "ios/Runner/Info.plist"
replace_in_file "Flutter Boilerplate" "$NEW_NAME" "pubspec.yaml"
replace_in_file "Flutter Boilerplate" "$NEW_NAME" "lib/core/constants/app_constants.dart"

# 3. After renaming, run: flutter pub get
echo "----------------------------------------"
echo "Running flutter pub get..."
flutter pub get

echo "----------------------------------------"
echo "Project rename complete!"
