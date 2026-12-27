#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
test "$(uname -s)" = Darwin
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT HUP INT TERM
make
MLX_SCREENSHOT="$tmp/map.png" ./cub3D map/map.cub
MLX_SCREENSHOT="$tmp/minimum.png" ./cub3D map/minimum.cub
for frame in "$tmp/map.png" "$tmp/minimum.png"; do
    test -s "$frame"
    sips -g pixelWidth -g pixelHeight "$frame" | grep -q 'pixelWidth: 1200'
    sips -g pixelHeight "$frame" | grep -q 'pixelHeight: 600'
done
if ./cub3D invalid.txt; then
    echo "Expected invalid extension to fail" >&2
    exit 1
fi
echo "macOS renderer smoke test passed."
