#!/usr/bin/env bash
# Builds the native libraries Yumori needs on a Samsung TV (CI only):
#   libisar.so  (Isar database core, isar-community tag 3.3.0-dev.3)
#   librhttp.so (packages/rhttp's Rust part)
# with the Tizen SDK's GCC (ARM, softfp ABI like Tizen itself) and the
# IoT-Headed 6.0 rootstrap as the sysroot (the TV rootstrap isn't public;
# flutter-tizen builds TV apps against this one too). Output: $1 (folder).
set -euo pipefail
OUT=$(realpath -m "${1:-native}")
mkdir -p "$OUT"

SDK=${TIZEN_SDK:-$HOME/tizen-studio}
GCC_DIR="$SDK/tools/arm-linux-gnueabi-gcc-9.2"
SYSROOT="$SDK/platforms/tizen-6.0/iot-headed/rootstraps/iot-headed-6.0-device.core"
test -x "$GCC_DIR/bin/arm-linux-gnueabi-gcc" || { echo "no Tizen GCC at $GCC_DIR"; ls "$SDK/tools"; exit 1; }
test -d "$SYSROOT" || { echo "no rootstrap at $SYSROOT"; find "$SDK/platforms" -maxdepth 4 -type d | head -30; exit 1; }

FLAGS="--sysroot=$SYSROOT -march=armv7-a -mfloat-abi=softfp -mfpu=vfpv3-d16"
cat > /tmp/tizen-cc <<EOF
#!/bin/sh
exec "$GCC_DIR/bin/arm-linux-gnueabi-gcc" $FLAGS "\$@"
EOF
cat > /tmp/tizen-cxx <<EOF
#!/bin/sh
exec "$GCC_DIR/bin/arm-linux-gnueabi-g++" $FLAGS "\$@"
EOF
chmod +x /tmp/tizen-cc /tmp/tizen-cxx
/tmp/tizen-cc --version | head -1

T=armv7-unknown-linux-gnueabi
rustup target add "$T"
export CARGO_TARGET_ARMV7_UNKNOWN_LINUX_GNUEABI_LINKER=/tmp/tizen-cc
export CC_armv7_unknown_linux_gnueabi=/tmp/tizen-cc CXX_armv7_unknown_linux_gnueabi=/tmp/tizen-cxx
export AR_armv7_unknown_linux_gnueabi="$GCC_DIR/bin/arm-linux-gnueabi-ar"
# Rust now links with its own lld, which chokes on the rootstrap's libutil.so;
# the GNU linker (last -fuse-ld wins) reads it fine.
export CARGO_TARGET_ARMV7_UNKNOWN_LINUX_GNUEABI_RUSTFLAGS="-C link-arg=-fuse-ld=bfd"
export BINDGEN_EXTRA_CLANG_ARGS="--target=armv7-linux-gnueabi --sysroot=$SYSROOT"

# Isar core
rm -rf /tmp/isar-src
git clone -q --depth 1 --branch 3.3.0-dev.3 https://github.com/isar-community/isar-community.git /tmp/isar-src
(cd /tmp/isar-src/packages/isar_core_ffi && ISAR_VERSION=3.3.0-dev.3 cargo build --release --target "$T")
find /tmp/isar-src -path "*$T/release/*" -name 'libisar*.so' | head -n 1 | xargs -I{} cp {} "$OUT/libisar.so"

# rhttp
(cd packages/rhttp/rust && CARGO_TARGET_ARMV7_UNKNOWN_LINUX_GNUEABI_RUSTFLAGS="-C link-arg=-fuse-ld=bfd --cfg reqwest_unstable" cargo build --release --target "$T")
cp "packages/rhttp/rust/target/$T/release/librhttp.so" "$OUT/librhttp.so"

test -s "$OUT/libisar.so" && test -s "$OUT/librhttp.so"
file "$OUT"/*.so
ls -la "$OUT"
