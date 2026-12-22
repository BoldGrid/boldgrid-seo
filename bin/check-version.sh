#!/usr/bin/env bash
#
# Check that every declared version agrees. Usage: bin/check-version.sh [expected-version]
set -euo pipefail
cd "$(dirname "$0")/.."

header=$(sed -n 's/^ \* Version: *//p' boldgrid-easy-seo.php | tr -d '[:space:]')
expected=${1:-$header}
package=$(sed -n 's/^  "version": "\(.*\)",$/\1/p' package.json)
stable=$(sed -n 's/^Stable tag: *//p' readme.txt | tr -d '[:space:]')
status=0

check() {
	if [ "$2" != "$expected" ]; then
		echo "$1 is '$2', expected '$expected'" >&2
		status=1
	fi
}

check 'Plugin header Version' "$header"
check 'package.json version' "$package"

# A release candidate must not become the wordpress.org stable version.
if [[ $expected != *-* ]]; then
	check 'readme.txt Stable tag' "$stable"
fi

[ "$status" -eq 0 ] && echo "Version $expected is consistent."
exit "$status"
