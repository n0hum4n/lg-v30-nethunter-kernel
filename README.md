# LG V30 H930DS (joan) on LineageOS 22.2

Local submission draft for Android 15, ARM64, single-slot boot. Hardware evidence covers the H930DS running 22.2-20261129-NIGHTLY-joan. Other joan variants are untested. The device reported SELinux Permissive throughout this audit. Enforcing compatibility remains unverified.

## Tested build

Linux 4.4.302-perf+ with KernelSU Next manual hooks. GNU Build ID `51770a2ddbafef50b4fe2b355aeebd923ed2dd8a`. The running kernel configuration and the first 20,422,656 bytes of boot matched the archived build. Root access and ARM64 Kali Rolling 2026.3 execution worked. An isolated tmpfs and OverlayFS read/write test passed. Ordinary Wi-Fi reconnected after an off/on cycle in a prior test.

The operator reports working desktop and USB HID sessions. Independent logs for these sessions are pending. A separate control build demonstrated passive WLAN reception and channel changes. Leaving monitor mode can crash WLAN firmware and require a reboot. Standard Docker prerequisites are incomplete.

## Source and packaging

Base sources are [LineageOS](https://github.com/LineageOS/android_kernel_lge_msm8998/commit/c022ed57679b432bff277eaca0a2366a72218925) and [KernelSU Next](https://github.com/KernelSU-Next/KernelSU-Next/tree/a54e4fa46c6cc25bcaa055cf14d790194beffed8). Reproduction requires the archived control changes, three HDD file changes, the archived joan configuration, Android Clang 19.0.1 r536225 and the ten original DTBs in order. A clean out-of-tree build completed successfully. See [BUILD.md](BUILD.md) for the comparison with the device-tested image. Public source attribution and redistribution review remain open.

The proposed installer input is `fifteen/joan-los/Image.gz-dtb`. Its archived SHA-256 is `cbe371dbbf95cd887d49de8c6a36df1697453e9f7bbf3eb11fbfd35449245ed8`. Installer validation remains pending. No installer is included.

## Owner hardware results · 13 December 2026

Proposed catalog features are `[KernelSU, HID-4, QCACLD, CDROM, RNDIS]`. The owner supplied these manual results from a separate ChatGPT session. Codex documented them without rerunning the tests.

- Image Mounter exported a 4.4 MiB non-bootable ISO as a read-only CD-ROM. A 32 MiB ext4 disk also passed read-only testing. The host read both control files and matched both SHA-256 digests. ADB remained available. Switching from optical to disk mode required a reboot. Writes and booting from ISO are untested.
- RNDIS and ADB worked together after resolving a host driver conflict. With local routing, the laptop received 5/5 replies (4.244 ms mean RTT) and the phone received 2/5 (6.132 ms). Reverse loss remains unexplained. Stability is unverified.
- Earlier owner tests confirmed keyboard press/release events in evtest, two-way HID reports, concurrent ADB, Android HID Keyboard v1.5.2 and mouse enumeration. Mouse movement is untested. QCACLD evidence covers passive 2.4/5 GHz reception, channel changes, Radiotap, RSSI and PCAP. Frame transmission remains unverified. The CDROM label describes observed functionality. DriveDroid patch provenance is unconfirmed.

## Source provenance and build

This source snapshot includes all 84 tracked KernelSU Next entries directly under KernelSU-Next. No nested checkout or submodule download is required. The imported tree matches local archive 64d8699faf71df9ae802e8787d520db658a88f9a based on [KernelSU Next legacy a54e4fa4](https://github.com/KernelSU-Next/KernelSU-Next/commit/a54e4fa46c6cc25bcaa055cf14d790194beffed8). The three local compatibility edits affect kernel/compat/kernel_compat.h, kernel/feature/adb_root.c and kernel/feature/selinux_hide.c within that tree.

Keep the upstream copyright notices, [Linux COPYING](COPYING), [KernelSU Next root license](KernelSU-Next/LICENSE) and [kernel license](KernelSU-Next/kernel/LICENSE). The source projects retain original authorship. Local archive commits record previously uncommitted changes with no individual authorship records. Four unrelated Lucy/Taimen firmware images were omitted from the source snapshot.

See [BUILD.md](BUILD.md) for the recorded version metadata and historical results. The control build used separate working directories. This consolidated checkout has been checked at file level only.
