#!/bin/sh
# Build ftpd.cia (SD, NAND and HOME saves, title id 000400000f7df200) from an existing build3ds/
# (run `arm-none-eabi-cmake` + `cmake --build` first).
# Needs bannertool and makerom on PATH. Run from the repository root.
set -eu

root=$(pwd)
out=$root/out
mkdir -p "$out"

# the title version FBI shows comes from the CMake project version
ver=$(sed -n 's/^project(ftpd VERSION \([0-9.]*\)).*/\1/p' CMakeLists.txt)
major=${ver%%.*}
rest=${ver#*.}
minor=${rest%%.*}
micro=${rest#*.}

# makerom needs an absolute RomFS path
sed "s#RootPath *:.*#RootPath : $root/build3ds/romfs#" meta/ftpd-cia.rsf > "$out/ftpd-cia.rsf"

bannertool makebanner -i meta/banner.png -a meta/audio.wav -o "$out/banner.bnr"
bannertool makesmdh -s ftpd -l "FTP server with HOME saves v$ver" -p "mtheall" -i meta/icon.png -o "$out/icon.icn"

makerom -f cia -o "$out/ftpd.cia" -elf build3ds/ftpd.elf -rsf "$out/ftpd-cia.rsf" \
	-icon "$out/icon.icn" -banner "$out/banner.bnr" -exefslogo -target t \
	-major "$major" -minor "$minor" -micro "$micro"
