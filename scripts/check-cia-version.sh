#!/bin/sh
# Fail unless the title version of a CIA (what FBI shows) matches the CMake project version.
# Usage: scripts/check-cia-version.sh out/ftpd.cia   (needs ctrtool on PATH, run from the repository root)
set -eu

ver=$(sed -n 's/^project(ftpd VERSION \([0-9.]*\)).*/\1/p' CMakeLists.txt)
got=$(ctrtool "$1" | sed -n 's/^|- TitleVersion: *\([0-9.]*\) .*/\1/p')

if [ "$got" != "$ver" ]; then
	echo "FAIL: $1 has title version '$got', CMakeLists.txt says '$ver'" >&2
	exit 1
fi
echo "OK: $1 is v$ver"
