#!/usr/bin/env bash
#
# Print the GitHub release title. Usage: bin/release-title.sh <version>
set -euo pipefail

version=${1:?Usage: bin/release-title.sh <version>}

case "${version%%-*}" in
	*.0.0) kind=Major ;;
	*.*.0) kind=Minor ;;
	*.*.*) kind=Patch ;;
	*) echo "Unexpected version: $version" >&2; exit 1 ;;
esac

echo "$kind Release $version"
