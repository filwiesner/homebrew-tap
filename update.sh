#!/bin/sh
# Points the formula at mop's latest release: ./update.sh
set -eu
cd "$(dirname "$0")"
formula=Formula/mop.rb
repo=https://github.com/filwiesner/mop

tag=$(curl -fsSLI -o /dev/null -w '%{url_effective}' "$repo/releases/latest")
version=${tag##*/v}
case $version in
  [0-9]*.[0-9]*.[0-9]*) ;;
  *)
    echo "Not a version: $tag" >&2
    exit 1
    ;;
esac
sums=$(curl -fsSL "$repo/releases/download/v$version/SHA256SUMS.txt")

new=$(mktemp)
trap 'rm -f "$new"' EXIT
printf '%s\n' "$sums" | awk -v version="$version" '
  NR == FNR { sum[$2] = $1; next }
  /^  version "/ { sub(/"[^"]*"/, "\"" version "\"") }
  /^ +url "/ {
    sub(/download\/v[^\/]*/, "download/v" version)
    file = $2; gsub(/.*\/|"/, "", file)
    if (length(sum[file]) != 64) { print "No checksum for " file > "/dev/stderr"; exit 1 }
  }
  /^ +sha256 "/ { sub(/"[^"]*"/, "\"" sum[file] "\"") }
  { print }
' - "$formula" >"$new"
cat "$new" >"$formula"
echo "mop $version"
