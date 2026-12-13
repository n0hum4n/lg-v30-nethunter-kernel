# Building the joan HDD candidate

Use Linux with Android Clang 19.0.1 r536225, GNU AArch64 and ARM EABI cross binutils, make, bc, bison, flex, Perl, Python and the kernel host development dependencies. Put the toolchain bin directories first on PATH. Work from the source root. The control build used GNU binutils 2.47.50.20261021 with the toolchain shared libraries available to the loader. KernelSU-Next is included as ordinary tracked files. Preserve the relative symlinks drivers/kernelsu and KernelSU-Next/kernel/include/uapi. The historical build used 2,993 upstream commits and tag v3.2.0-legacy. In a single repository the upstream Kbuild falls back to version 1 unless supplied with version metadata. The make arguments below supply the recorded values without a nested Git database.

```bash
set -euo pipefail
out=$(mktemp -d)
export KBUILD_BUILD_USER=joan KBUILD_BUILD_HOST=local KBUILD_BUILD_VERSION=1
export KBUILD_BUILD_TIMESTAMP='Fri Dec 11 00:00:00 UTC 2026'
args=(KSU_GIT_VERSION_VALID=1 KSU_GIT_VERSION=2993 KSU_GIT_TAG=v3.2.0-legacy O="$out" ARCH=arm64 CC=clang CROSS_COMPILE=aarch64-linux-gnu- CROSS_COMPILE_ARM32=arm-linux-gnueabi-)
cp joan-hdd.config "$out/.config"
make "${args[@]}" olddefconfig
cmp joan-hdd.config "$out/.config"
make "${args[@]}" -j8 Image.gz
bash joan-dtbs.sh "$out/boards" "$out/scripts/dtc/dtc"
cat "$out/arch/arm64/boot/Image.gz" "$out/boards/ordered.dtb" > "$out/joan-Image.gz-dtb"
readelf -n "$out/vmlinux" | grep 'Build ID'
sha256sum "$out/joan-Image.gz-dtb"
```

## Control build results

The clean build completed on 2026-12-13 using the detached upstream revisions plus the local changes. The device-tested HDD image retains Build ID `51770a2ddbafef50b4fe2b355aeebd923ed2dd8a`. The control build has Build ID `7f4679732405066867466f82c5f85647a5afb8f5` and was only tested on the build host.

| Image.gz-dtb | SHA-256 |
| --- | --- |
| Device-tested HDD | `cbe371dbbf95cd887d49de8c6a36df1697453e9f7bbf3eb11fbfd35449245ed8` |
| Clean control build | `0ecde817c05e56b6798ae4d3358226f9821cbef127a6552ebd659a2c43e9820b` |

All ten ordered DTBs matched byte for byte. The kernel configuration, compiler identification and release matched. Embedded source paths and a newly generated module-signing certificate differed. With mandatory module signatures, the certificate affects module trust. Keep generated private keys and build output outside the source tree. The payload excludes the Android boot header and ramdisk.

The consolidated tree was successfully rebuilt and boot-tested on December 13, 2026.

Build ID: `1379d0356f65e636244b4f8d9004a29f71dadd55`.

All ten DTBs matched the reference build byte for byte. Basic Android functionality was verified on the device. The version arguments reflect the archived Kbuild calculation (30000 + 2993 + 200 = 33193). Check the version and tag against the reference build when validating a future build.
