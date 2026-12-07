#!/usr/bin/env bash
# Usage: generate-changelog.sh <current-tag> <output-file>
set -euo pipefail

PACKAGE="deli-printer-driver"
CURRENT_TAG="${1:?current tag required}"
OUTPUT="${2:?output file required}"
: "${DEBFULLNAME:?DEBFULLNAME not set}"
: "${DEBEMAIL:?DEBEMAIL not set}"

mapfile -t tags < <(git tag --merged "$CURRENT_TAG" --sort=-version:refname)

tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT

for i in "${!tags[@]}"; do
  tag="${tags[$i]}"
  range="$tag"
  if (( i + 1 < ${#tags[@]} )); then
    range="${tags[$((i + 1))]}..$tag"
  fi

  entries=$(
    git log "$range" --no-merges --format='%s' |
      awk '
        !seen[$0]++ &&
        $0 != "Initial commit" &&
        $0 !~ /^Update README\.md$/ { print "  * " $0 "." }
      '
  )

  {
    echo "$PACKAGE (${tag#v}) unstable; urgency=medium"
    echo
    echo "${entries:-  * Release $tag.}"
    echo
    echo " -- ${DEBFULLNAME} <${DEBEMAIL}>  $(git log -1 --format=%cD "$tag")"
    echo
  } >> "$tmp"
done

mv "$tmp" "$OUTPUT"
trap - EXIT