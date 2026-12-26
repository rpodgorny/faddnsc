#!/bin/bash
# Upload .deb packages to the aptly repository and republish it.
#
#   DEB_UPLOAD_URL=https://deb.asterix.cz DEB_UPLOAD_AUTH=user:password scripts/deb-upload.sh *.deb
#
# Works from any CI: plain curl against the aptly REST API behind basic auth.
# Fails if aptly rejects any package (e.g. same name and version, different contents).
set -euo pipefail

: "${DEB_UPLOAD_URL:?set DEB_UPLOAD_URL, e.g. https://deb.asterix.cz}"
: "${DEB_UPLOAD_AUTH:?set DEB_UPLOAD_AUTH as user:password}"
repo=${DEB_UPLOAD_REPO:-main}
distribution=${DEB_UPLOAD_DISTRIBUTION:-stable}

if [ $# -eq 0 ]; then
	echo "usage: $0 <package.deb>..." >&2
	exit 2
fi

api() {
	curl --fail-with-body --silent --show-error --user "$DEB_UPLOAD_AUTH" "$@"
}

dir="upload-$(date +%s)-$$"
files=()
for f in "$@"; do
	files+=(--form "file=@$f")
done

echo "uploading $# file(s) to $DEB_UPLOAD_URL"
api "${files[@]}" "$DEB_UPLOAD_URL/api/files/$dir"
echo

echo "adding to repo $repo"
report=$(api -X POST "$DEB_UPLOAD_URL/api/repos/$repo/file/$dir")
echo "$report"
failed=$(echo "$report" | jq -r '.FailedFiles | length')
warnings=$(echo "$report" | jq -r '.Report.Warnings | length')
if [ "$failed" != 0 ] || [ "$warnings" != 0 ]; then
	echo "aptly rejected packages (failed: $failed, warnings: $warnings)" >&2
	api -X DELETE "$DEB_UPLOAD_URL/api/files/$dir" >/dev/null || true
	exit 1
fi

echo "publishing $distribution"
api -X PUT -H 'Content-Type: application/json' --data '{}' \
	"$DEB_UPLOAD_URL/api/publish/:./$distribution"
echo
