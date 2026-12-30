#!/usr/bin/env bash
set -euo pipefail

# The original repository stores Java and Fabric metadata in its root.
# Move them into Gradle/Fabric's standard source layout before building.
mkdir -p src/main/java/ai/bot src/main/resources

for file in ./*.java; do
  [ -f "$file" ] || continue
  mv "$file" src/main/java/ai/bot/
done

for file in ./fabric.mod.json ./aiplayer.mixins.json; do
  [ -f "$file" ] || continue
  mv "$file" src/main/resources/
done

if ! command -v gradle >/dev/null 2>&1; then
  echo "Gradle is not installed. Run this from GitHub Actions, or install Gradle 8.10.2+ locally."
  exit 127
fi

gradle --no-daemon clean build
echo "Build output:"
find build/libs -maxdepth 1 -type f -name '*.jar' -print
