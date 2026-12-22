#!/usr/bin/env bash
#
# Print the readme.txt changelog lines for one version. Usage: bin/changelog.sh <version>
set -euo pipefail
cd "$(dirname "$0")/.."

version=${1:?Usage: bin/changelog.sh <version>}

notes=$(awk -v version="$version" '
	{ sub(/\r$/, "") }
	/^== / { in_changelog = ($0 ~ /^== Changelog ==/); found = 0; next }
	in_changelog && /^= .* =[ \t]*$/ {
		heading = $0
		gsub(/^= *| *=[ \t]*$/, "", heading)
		found = (heading == version)
		next
	}
	found { print }
' readme.txt | sed '/./,$!d')

if ! grep -q '^\* ' <<<"$notes"; then
	echo "readme.txt has no changelog entry for $version" >&2
	exit 1
fi

printf '%s\n' "$notes"
