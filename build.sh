#!/bin/bash
set -eu
cd "$(dirname "$0")"
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT
app="$stage/KlarSchritt.app/Contents"
mkdir -p "$app/MacOS"
cp Info.plist "$app/"
swiftc -target arm64-apple-macos14.0 -module-cache-path "${TMPDIR:-/tmp}/klar-modules" Planner.swift App.swift -o "$app/MacOS/KlarSchritt"
codesign --force --sign - "$stage/KlarSchritt.app"
ditto --noextattr "$stage/KlarSchritt.app" KlarSchritt.app
swiftc -target arm64-apple-macos14.0 -module-cache-path "${TMPDIR:-/tmp}/klar-modules" Planner.swift Console.swift -o KlarSchritt.command
