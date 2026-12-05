#!/bin/sh
# Compiles the CoreBluetooth helper (needs Xcode command line tools: xcode-select --install).
# Usage: mac/build.sh <output-dir>   (relative to where you run it; defaults to the mac/ folder)
set -e
# Resolve the output dir against the caller's working directory before cd'ing into mac/,
# otherwise `mac/build.sh dist` would build into mac/dist instead of ./dist.
out="${1:-$(dirname "$0")}"
mkdir -p "$out"
out="$(cd "$out" && pwd)"
cd "$(dirname "$0")"
swiftc -O zei-ble.swift -o "$out/zei-ble" \
  -Xlinker -sectcreate -Xlinker __TEXT -Xlinker __info_plist -Xlinker Info.plist
echo "Built $out/zei-ble"
