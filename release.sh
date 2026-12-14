#!/usr/bin/env bash
# Package Forsooth rotations from the live Synapse folder and publish a GitHub release.
#
#   ./release.sh sync               copy the built Forsooth.lua files into the repo (no commit)
#   ./release.sh publish "notes"    sync, zip, commit, tag (YYYY.MM.DD[.N]) and create the release
#
# Every release carries one zip per class plus Forsooth_All.zip, so
# releases/latest/download/Forsooth_<Class>.zip always serves the newest build.
set -euo pipefail

SYN="${SYNAPSE_DIR:-/c/Users/egrie/Downloads/v1acY5EgqK/372aaee9bc67cf1444442f0b/scripts_data/scripts/synapse}"
CLASSES="${CLASSES:-Paladin Shaman Druid Hunter Mage Priest Rogue Warlock Warrior}"
LISTS="combat preparation fleeing"
ROOT="$(cd "$(dirname "$0")" && pwd)"
GH="${GH:-gh}"
command -v "$GH" >/dev/null || GH="/c/Program Files/GitHub CLI/gh.exe"

sync() {
  for c in $CLASSES; do
    for l in $LISTS; do
      src="$SYN/rotations/$l/forever/$c/Forsooth.lua"
      dst="$ROOT/$c/rotations/$l/forever/$c/Forsooth.lua"
      [ -f "$src" ] || { echo "missing $src" >&2; exit 1; }
      mkdir -p "$(dirname "$dst")"
      cp "$src" "$dst"
    done
  done
}

zipall() {
  rm -rf "$ROOT/dist" && mkdir -p "$ROOT/dist"
  local tar=/c/Windows/System32/tar.exe   # bsdtar: -a picks zip from the extension, forward-slash paths
  for c in $CLASSES; do
    (cd "$ROOT/$c" && "$tar" -a -cf "../dist/Forsooth_$c.zip" rotations)
  done
  tmp="$ROOT/dist/.all"; mkdir -p "$tmp"
  for c in $CLASSES; do cp -r "$ROOT/$c/rotations" "$tmp/"; done
  (cd "$tmp" && "$tar" -a -cf "../Forsooth_All.zip" rotations)
  rm -rf "$tmp"
}

case "${1:-}" in
  sync) sync; git -C "$ROOT" status -s ;;
  publish)
    notes="${2:?release notes required}"
    sync; zipall
    tag="$(date +%Y.%m.%d)"; n=1
    while git -C "$ROOT" rev-parse -q --verify "refs/tags/$tag" >/dev/null; do n=$((n+1)); tag="$(date +%Y.%m.%d).$n"; done
    git -C "$ROOT" add -A
    git -C "$ROOT" diff --cached --quiet || git -C "$ROOT" commit -q -m "Release $tag" -m "$notes"
    git -C "$ROOT" tag "$tag"
    git -C "$ROOT" push -q origin main "$tag"
    "$GH" release create "$tag" "$ROOT"/dist/*.zip --title "$tag" --notes "$notes"
    ;;
  *) sed -n '2,8p' "$0"; exit 1 ;;
esac
