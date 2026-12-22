#!/usr/bin/env bash
# Mirrors a NetLogo Web version as a GitHub release, along with the source it was built from.
# usage: ./release.sh 2.16.3
set -euo pipefail

version=${1:?usage: ./release.sh <version>}
cd "$(dirname "$0")"
files=$(mktemp -d)
trap 'rm -rf "$files"' EXIT

github=https://github.com/NetLogo
raw=https://raw.githubusercontent.com/NetLogo
download() { curl -fsSL --retry 3 "$1" -o "$files/$2"; }

# the commit at the end of a version in a build.sbt, e.g. val tortoiseVersion = "1.0-9e95d73"
pinned_commit() {
  curl -fsSL "$1/build.sbt" | sed -nE "s/^val $2 *= *\".*-([0-9a-f]{7,40})\".*/\1/p" | grep .
}

tortoise=$(pinned_commit "$raw/Galapagos/v$version" tortoiseVersion)
netlogo=$(pinned_commit "$raw/Tortoise/$tortoise" nlDependencyVersion)

page=netlogo-web-$version.html
original=https://www.netlogoweb.org/versions/$version.html
download "$original" "$page"
download "$raw/Galapagos/v$version/LICENSE.txt" LICENSE.txt
download "$github/Galapagos/archive/v$version.tar.gz" "source-galapagos-v$version.tar.gz"
download "$github/Tortoise/archive/$tortoise.tar.gz" "source-tortoise-$tortoise.tar.gz"
download "$github/NetLogo/archive/$netlogo.tar.gz" "source-netlogo-$netlogo.tar.gz"
sha256=$(shasum -a 256 "$files/$page" | cut -d' ' -f1)

git tag "$version"
git push origin "$version"
gh release create "$version" "$files"/* --verify-tag --title "NetLogo Web $version" --notes "Unmodified copy of $original

sha256 \`$sha256\`

Source: [Galapagos \`v$version\`]($github/Galapagos/tree/v$version), [Tortoise \`$tortoise\`]($github/Tortoise/tree/$tortoise), [NetLogo \`$netlogo\`]($github/NetLogo/tree/$netlogo)"
echo "sha256:$sha256"
