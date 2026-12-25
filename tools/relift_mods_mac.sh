#!/usr/bin/env bash
# Make the enabled mods' code patches (hext) run natively: their patched code is lifted into
# the app, instead of running in the x86 interpreter (docs/ROADMAP.md M4 hext). Reads the
# launcher's profile, writes analysis/ffnx_manifests/hext_profile_*.json, re-lifts and rebuilds.
# usage: bash tools/relift_mods_mac.sh [profile.xml [app]]
#   profile.xml  default: the launcher's
#   app          the copy of GJ Materia.app that is played (in Applications): the new build
#                replaces it. The launcher passes its own path.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PROFILE="${1:-$HOME/Library/Application Support/FF7Recomp/mods/profile.xml}"
APP="${2:-}"
BUILT="$ROOT/build/macos/GJ Materia.app"
OUT="$ROOT/build/hext-manifest"
L="$ROOT/external/deps/lzma"
die() { echo "$*" >&2; exit 1; }

# The launcher's shell has not the paths a Terminal has, and GJ Materia Installer keeps its tools
# in a folder of its own: first where build_mac.sh found them, then there, then Homebrew's.
TOOLS="$HOME/Library/Application Support/GJ Materia Installer/tools"
WAS=$(cat "$ROOT/build/tools-path.txt" 2>/dev/null || true)
export PATH="${WAS:+$WAS:}$TOOLS/venv/bin:$TOOLS/bin:$TOOLS/CMake.app/Contents/bin:$PATH:/opt/homebrew/bin:/usr/local/bin"
command -v cmake >/dev/null || die "cmake is missing: open GJ Materia Installer again and press Install (or: brew install cmake ninja)"
if ! python3 -c 'import capstone' 2>/dev/null; then      # the first python3 may not be the one that has it
  py=""
  while IFS= read -r p; do
    [ -x "$p/python3" ] && "$p/python3" -c 'import capstone' 2>/dev/null && { py=$p; break; }
  done < <(printf '%s\n' "$PATH" | tr ':' '\n')
  [ -n "$py" ] || die "Python's capstone is missing: open GJ Materia Installer again and press Install (or: python3 -m pip install --user capstone)"
  PATH="$py:$PATH"
fi
[ -f "$ROOT/build/macos/CMakeCache.txt" ] && [ -f "$ROOT/game/ff7_en.exe" ] ||
  die "no finished build in $ROOT: open GJ Materia Installer again and press Install"

mkdir -p "$OUT" "$ROOT/analysis/ffnx_manifests"
if [ ! -x "$OUT/hext_manifest" ] || [ -n "$(find "$ROOT/src/mods" "$ROOT/tools/hext_manifest.cpp" -newer "$OUT/hext_manifest")" ]; then
  echo "== building the hext manifest tool"
  # RECOMP_FLAT_MEMORY: this tool has no game memory (no g_mem_base to link with) and reads none
  (cd "$OUT" && clang -c -O1 -I"$ROOT/src/mods" -I"$L" "$ROOT/src/mods/lzs.c" "$L/LzmaDec.c" && \
   clang++ -std=c++20 -O1 -DRECOMP_FLAT_MEMORY -I"$ROOT/src/mods" -I"$L" -I"$ROOT/external/deps/pugixml/src" \
     "$ROOT/tools/hext_manifest.cpp" "$ROOT/src/mods/hext.cpp" "$ROOT/src/mods/iro.cpp" "$ROOT/src/mods/modinfo.cpp" \
     "$ROOT/src/mods/mods.cpp" "$ROOT/src/mods/runtimevar.cpp" "$ROOT/external/deps/pugixml/src/pugixml.cpp" lzs.o LzmaDec.o -o hext_manifest)
fi
echo "== the mods' code patches"
rm -f "$ROOT"/analysis/ffnx_manifests/hext_profile_*.json
"$OUT/hext_manifest" "$ROOT/game/ff7_en.exe" "$ROOT/analysis/ffnx_manifests" "$PROFILE" 2> >(grep -v '^\[mods\]' >&2)
echo "== lifting"
bash "$ROOT/tools/lift_mac.sh"
echo "== building"
LOG="$OUT/build.log"
cmake --build "$ROOT/build/macos" -- -j"$(sysctl -n hw.ncpu)" > "$LOG" 2>&1 || {
  grep -E ': error:|FAILED:|^ninja: ' "$LOG" | head -20 >&2 || true
  die "the build failed (the whole log: $LOG)"
}
[ -x "$BUILT/Contents/MacOS/GJ Materia" ] || die "the build made no app: $BUILT"

# The copy that is played gets the new code too. Copied beside it, then swapped in: the app that
# is running keeps the files it was started from until it quits.
real() { (cd "$1" 2>/dev/null && pwd -P) || true; }
if [ -n "$APP" ] && [ "$(real "$APP")" != "$(real "$BUILT")" ]; then
  echo "== updating $APP"
  case "$APP" in /*/?*.app) ;; *) die "not an app: $APP" ;; esac
  NEW="${APP%.app}.new-$$"
  OLD="${APP%.app}.old-$$"
  byhand="The new code is built, but this copy of the app could not be replaced. In Finder, drag the built one over it: $BUILT"
  /usr/bin/ditto "$BUILT" "$NEW" || { rm -rf "$NEW"; die "$byhand"; }
  mv "$APP" "$OLD" || { rm -rf "$NEW"; die "$byhand"; }
  mv "$NEW" "$APP" || { mv "$OLD" "$APP"; rm -rf "$NEW"; die "$byhand"; }
  rm -rf "$OLD" || echo "(the old copy is still there, delete it: $OLD)"
fi
echo "done: the mods' patched code now runs natively"
