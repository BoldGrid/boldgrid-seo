#!/usr/bin/env bash
#
# Build the production ZIP from the tracked files, as they are in the working tree.
# Run "yarn build" first. Usage: bin/build-zip.sh [output.zip]
set -euo pipefail
cd "$(dirname "$0")/.."

slug=boldgrid-easy-seo
output=$(realpath -m "${1:-$slug.zip}")
stage=$(mktemp -d "$PWD/.build-zip.XXXXXX")
trap 'rm -rf "$stage"' EXIT

# Everything tracked ships, except development files and hidden files.
mkdir "$stage/$slug"
git ls-files -z -- . \
	':(exclude)bin' \
	':(exclude)tests' \
	':(exclude)README.md' \
	':(exclude)gulpfile.js' \
	':(exclude)karma.conf.js' \
	':(exclude)package.json' \
	':(exclude)yarn.lock' \
	':(exclude,glob)**/.*' \
	':(exclude,glob)**/.*/**' |
	xargs -0 cp --parents -pt "$stage/$slug"

rm -f "$output"
(cd "$stage" && find "$slug" -type f | LC_ALL=C sort | zip -qX "$output" -@)
echo "Created $output"
