#!/usr/bin/env bash
set -euo pipefail

ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
BOX64="$ROOT/box64"
BOX86="$ROOT/box86"
DIST="${DIST:-$ROOT/dist}"
JOBS="${JOBS:-4}"

BOX64_CC="${BOX64_CC:-aarch64-linux-gnu-gcc}"
BOX86_CC="${BOX86_CC:-arm-linux-gnueabihf-gcc}"

# Box64: the official ANDROID_GLIBC target, compiled against glibc (not bionic).
rm -rf "$BOX64/build-glibc"
cmake -S "$BOX64" -B "$BOX64/build-glibc" \
    -DARM64=1 -DWINLATOR_GLIBC=1 -DARM_DYNAREC=1 -DBAD_SIGNAL=1 \
    -DCMAKE_BUILD_TYPE=Release -DNOGIT=1 \
    -DCMAKE_C_COMPILER="$BOX64_CC"
cmake --build "$BOX64/build-glibc" --target box64 -j"$JOBS"

# Box86: 32-bit ARM (armhf) glibc build for a 64-bit ARM host.
rm -rf "$BOX86/build-glibc"
cmake -S "$BOX86" -B "$BOX86/build-glibc" \
    -DARM64=1 -DBAD_SIGNAL=1 \
    -DCMAKE_BUILD_TYPE=Release -DNOGIT=1 \
    -DCMAKE_C_COMPILER="$BOX86_CC"
cmake --build "$BOX86/build-glibc" --target box86 -j"$JOBS"

install -d "$DIST"
install -m 0755 "$BOX64/build-glibc/box64" "$DIST/box64"
install -m 0755 "$BOX86/build-glibc/box86" "$DIST/box86"
(
    cd "$DIST"
    sha256sum box64 box86 > SHA256SUMS
)

echo "Built:"
ls -lh "$DIST/box64" "$DIST/box86" "$DIST/SHA256SUMS"
