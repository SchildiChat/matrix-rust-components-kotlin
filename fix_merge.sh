#!/bin/bash

# After running `git merge` against upstream,
# this script is probably the first thing you will want to run,
# to solve some avoidable merge conflicts for you.

set -e

mydir="$(dirname "$(realpath "$0")")"

pushd "$mydir"

git checkout HEAD -- buildSrc/src/main/kotlin/BuildVersionsSDK.kt
git checkout MERGE_HEAD -- sdk/sdk-android/src/main/kotlin/org/matrix/rustcomponents/sdk/matrix_sdk_ffi.kt

popd
