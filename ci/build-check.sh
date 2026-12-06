#!/usr/bin/env bash
# Goobix Driver — developed collaboratively by PS Tehnik and ChatGPT.
# Original upstream authorship and licenses are retained.
# Research build only; no installation or authentication changes.
set -euo pipefail
export LC_ALL=C
ROOT=$(cd -- "$(dirname -- "$0")/.." && pwd)
REV=8c3674092ed29bfc6bf0fcf73b24fd821393508c
WORK=$(mktemp -d)
trap 'rm -rf -- "$WORK"' EXIT
SRC="$WORK/src"
if [[ $# == 1 ]]; then
    # Local offline test using the previously verified source archive.
    printf '%s  %s\n' 'e00fd236ada8e4a3788a546aa1789680c650b56126dca70d10b107909aeed7ae' "$1" | sha256sum -c -
    mkdir "$SRC"
    tar -xzf "$1" -C "$SRC"
elif [[ $# == 0 ]]; then
    git init -q "$SRC"
    git -C "$SRC" remote add origin https://github.com/buxel/libfprint.git
    git -C "$SRC" fetch --no-tags --depth=1 origin "$REV"
    git -C "$SRC" checkout --detach FETCH_HEAD
    [[ $(git -C "$SRC" rev-parse HEAD) == "$REV" ]]
else
    echo "Usage: $0 [verified-upstream-archive]" >&2
    exit 2
fi
for patch in goobix-local.patch release-notices.patch; do
    git -C "$SRC" apply --check "$ROOT/patches/$patch"
    git -C "$SRC" apply "$ROOT/patches/$patch"
done
meson setup "$WORK/build" "$SRC" --wrap-mode=nodownload -Ddrivers=goodixtls511 -Dgoodixtls=enabled -Ddoc=false -Dgtk-examples=false -Dinstalled-tests=false -Dintrospection=false -Dudev_hwdb=disabled -Dudev_rules=disabled
ninja -C "$WORK/build" -j2
meson test -C "$WORK/build" --no-rebuild --suite unit-tests --print-errorlogs
sha256sum "$WORK/build/libfprint/libfprint-2.so.2.0.0"
echo "Research build and unit checks passed. No installation performed."
