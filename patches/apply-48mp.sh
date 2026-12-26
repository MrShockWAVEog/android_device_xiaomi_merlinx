#!/bin/sh
# Run from the Android source root, or pass the frameworks/av checkout.
set -eu
dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
av=${1:-frameworks/av}
patch=$dir/Merlin-48MP-frameworks_av.patch
test -f "$av/services/camera/libcameraservice/utils/SessionConfigurationUtils.cpp" || {
    echo "Missing frameworks/av camera service in $av" >&2
    exit 1
}
if git -C "$av" apply --reverse --check "$patch" 2>/dev/null; then
    echo "Merlin 48MP patch already applied"
    exit 0
fi
git -C "$av" apply --check "$patch"
git -C "$av" apply "$patch"
echo "Applied Merlin 48MP patch to $av"
