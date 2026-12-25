#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

MANIFEST="${1:-org.sumwars.SummoningWars.yaml}"
REPO_DIR="repo"
BUILD_DIR="build-dir"

APP_ID="$(sed -n 's/^app-id:[[:space:]]*//p' "$MANIFEST" | head -n1)"
if [[ -z "$APP_ID" ]]; then
  echo "Could not determine app-id from $MANIFEST" >&2
  exit 1
fi

BUNDLE="${APP_ID}.flatpak"

if ! command -v flatpak-builder >/dev/null 2>&1; then
  echo "flatpak-builder is not installed" >&2
  exit 1
fi

if ! command -v flatpak >/dev/null 2>&1; then
  echo "flatpak is not installed" >&2
  exit 1
fi

echo "Building $APP_ID from $MANIFEST..."
flatpak-builder --user --force-clean --repo="$REPO_DIR" "$BUILD_DIR" "$MANIFEST"

echo "Exporting $BUNDLE..."
flatpak build-bundle --runtime-repo=https://flathub.org/repo/flathub.flatpakrepo \
  "$REPO_DIR" "$BUNDLE" "$APP_ID"

echo "Built $BUNDLE"
