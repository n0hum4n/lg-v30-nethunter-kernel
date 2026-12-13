#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")" && pwd)
dts="$root/arch/arm64/boot/dts"
board="$dts/lge/msm8998-joan/msm8998-joan_global_com"
out=${1:?Supply an empty external output directory}
dtc=${2:?Supply the path to the kernel DTC executable}
mkdir -p "$out"
test ! -e "$out/ordered.dtb"
for rev in 0 1_0 1_3 d c 1_2 b e 1_1 a; do
    name="msm8998-joan_global_com_rev-$rev"
    clang -E -nostdinc -I"$dts" -I"$dts/include" -I"$root/drivers/of/testcase-data" \
        -undef -D__DTS__ -x assembler-with-cpp -MD -MF "$out/$name.d" \
        -o "$out/$name.pre" "$board/$name.dts"
    "$dtc" -O dtb -o "$out/$name.dtb" -b 0 -i "$board/" -Wno-unit_address_vs_reg "$out/$name.pre"
    cat "$out/$name.dtb" >> "$out/ordered.dtb"
done
cd "$out"
echo '70568589c2eb9d47785fc5fd7e3824349c64f44a75c199b734dc33880179646c  ordered.dtb' | sha256sum -c -
