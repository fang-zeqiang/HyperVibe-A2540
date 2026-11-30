#!/bin/bash
# Package the prebuilt fork executable with the pinned upstream audio stack.
set -euo pipefail
repo=$(cd "$(dirname "$0")/.." && pwd)
pkg=${1:?Supply the upstream Full Setup pkg}
out=${2:?Supply an output directory}
version=0.2.0-a2540.1
expected=9a92be71dc6f2f6afeb8ac5b3b89661dda797b795b10c263510fcfb1bb221159
[[ $(shasum -a 256 "$pkg" | cut -d ' ' -f 1) == "$expected" ]]
[[ -x "$repo/app/HyperVibe" ]]
mkdir -p "$out"
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT
pkgutil --expand-full "$pkg" "$stage/full"
component="$stage/full/HyperVibePayload.pkg"
payload="$component/Payload/Library/Application Support/HyperVibe Installer/payload"
app="$payload/HyperVibe.app"
cp "$repo/examples/config.jsonc" "$payload/config.jsonc"
cp "$repo/app/HyperVibe" "$app/Contents/MacOS/HyperVibe"
plist="$app/Contents/Info.plist"
for key in SUFeedURL SUPublicEDKey SUEnableAutomaticChecks SUAllowsAutomaticUpdates SUAutomaticallyUpdate SUScheduledCheckInterval SUVerifyUpdateBeforeExtraction; do
    plutil -remove "$key" "$plist"
done
plutil -replace HyperVibeReleaseVersion -string "$version" "$plist"
codesign --force --sign - --entitlements "$repo/app/HyperVibe.entitlements" "$app"
codesign --verify --deep --strict "$app"
echo "A2540 fork $version, https://github.com/fang-zeqiang/HyperVibe-A2540" >> "$payload/BUILD-INFO.txt"
(cd "$payload" && find . -type f ! -name PAYLOAD-SHA256SUMS.txt -exec shasum -a 256 '{}' + > "$stage/sums")
cp "$stage/sums" "$payload/PAYLOAD-SHA256SUMS.txt"
pkgbuild --root "$component/Payload" --ownership recommended --identifier com.hypervibe.full --version 0.2.0 --install-location / --component-plist "$repo/dist/pkg/components.plist" --scripts "$component/Scripts" "$stage/HyperVibePayload.pkg"
sed -e 's/@@VERSION@@/0.2.0/g' -e 's|<title>HyperVibe</title>|<title>HyperVibe A2540</title>|' "$repo/dist/pkg/Distribution.xml" > "$stage/Distribution.xml"
file="HyperVibe-$version-arm64.pkg"
productbuild --package-path "$stage" --distribution "$stage/Distribution.xml" --resources "$stage/full/Resources" "$out/$file"
(cd "$out" && shasum -a 256 "$file" > SHA256SUMS.txt)
