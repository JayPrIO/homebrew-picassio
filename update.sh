#!/bin/bash
# Points the cask at the newest Picassio release. Does nothing if it's current.
set -euo pipefail
cd "$(dirname "$0")"
releases="${RELEASES:-https://github.com/JayPrIO/picassio-app/releases}"
cask=Casks/picassio.rb

# GitHub sends releases/latest to releases/tag/<version>, leaving out
# pre-releases. With no release yet, it goes to the releases page instead.
latest="$(curl -fsSL -o /dev/null -w '%{url_effective}' "$releases/latest")"
version="${latest##*/tag/}"
if [[ ! "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    echo "No release yet."
    exit
fi

zip="$(mktemp)"
trap 'rm -f "$zip"' EXIT
curl -fsSL -o "$zip" "$releases/download/$version/Picassio-$version.zip"
sha="$(shasum -a 256 "$zip" | cut -d ' ' -f 1)"
sed -E -e "s/^  version \".*\"/  version \"$version\"/" -e "s/^  sha256 \".*\"/  sha256 \"$sha\"/" "$cask" > "$cask.new"
mv "$cask.new" "$cask"
echo "Picassio $version, $sha"
