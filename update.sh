#!/bin/bash
# Points each cask at the newest Picassio it offers:
#
#   picassio           releases only, such as 1.2.0
#   picassio@beta      also 1.2.0-beta.3 and 1.2.0-stable.1
#   picassio@canary    also 1.2.0-canary.7, so every version there is
#
# For the same number, canary comes before beta, then stable, then the release.
# So people on a test version move on to the release once it's out.
#
# Needs GitHub's gh, signed in. BUILDS and DOWNLOADS replace GitHub in tests.
set -euo pipefail
cd "$(dirname "$0")"
repo=JayPrIO/picassio-app
downloads="${DOWNLOADS:-https://github.com/$repo/releases/download}"

# Every version whose zip is there to download.
builds="${BUILDS:-$(gh api --paginate "repos/$repo/releases?per_page=100" \
    --jq '.[] | select(.draft | not) | select("Picassio-" + .tag_name + ".zip" == .assets[].name) | .tag_name')}"

# Prints the newest version, given the kinds of test versions to include.
newest() {
    local kinds="$1"
    grep -E "^[0-9]+\.[0-9]+\.[0-9]+(-($kinds)\.[0-9]+)?$" <<< "$builds" |
        sed -E -e 's/^([0-9]+)\.([0-9]+)\.([0-9]+)$/\1 \2 \3 4 0 &/' \
            -e 's/^([0-9]+)\.([0-9]+)\.([0-9]+)-([a-z]+)\.([0-9]+)$/\1 \2 \3 \4 \5 &/' \
            -e 's/ canary / 1 /; s/ beta / 2 /; s/ stable / 3 /' |
        sort -k1,1n -k2,2n -k3,3n -k4,4n -k5,5n | tail -1 | cut -d ' ' -f 6
}

zip="$(mktemp)"
trap 'rm -f "$zip"' EXIT

update() {
    local cask="Casks/$1.rb" version sha
    version="$(newest "$2" || true)"
    if [[ -z "$version" ]]; then
        echo "$1: nothing to offer yet"
        return
    fi
    curl --proto '=https,file' -fsSL -o "$zip" "$downloads/$version/Picassio-$version.zip"
    sha="$(shasum -a 256 "$zip" | cut -d ' ' -f 1)"
    sed -E -e "s/^  version \".*\"/  version \"$version\"/" -e "s/^  sha256 \".*\"/  sha256 \"$sha\"/" "$cask" > "$cask.new"
    mv "$cask.new" "$cask"
    echo "$1: $version, $sha"
}

update picassio none
update picassio@beta "beta|stable"
update picassio@canary "canary|beta|stable"
