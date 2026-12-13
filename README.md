# LG V30 — Custom Linux Kernel for Android 15

A custom Linux 4.4.302 kernel adapted for the LG V30 H930DS running LineageOS 22.2, with KernelSU Next and Kali NetHunter compatibility.

## Device compatibility

| Parameter | Tested configuration |
|---|---|
| Device | LG V30+ H930DS |
| Codename | joan |
| SoC | Qualcomm Snapdragon 835 (MSM8998) |
| Architecture | ARM64 |
| Android | 15 |
| ROM | LineageOS 22.2 |
| ROM build | 22.2-20261129-NIGHTLY-joan |
| Kernel | Linux 4.4.302-perf+ |
| Root solution | KernelSU Next |
| Kali environment | Kali Rolling 2026.3 ARM64 |

Other LG V30 variants have not been tested.

## Hardware-tested features

| Feature | Status |
|---|---|
| KernelSU Next | Verified |
| Kali ARM64 chroot | Verified |
| NetHunter Terminal | Verified |
| KeX / XFCE desktop | Verified |
| Wireshark GUI | Verified |
| Standard Wi-Fi connectivity | Verified |
| Internal Wi-Fi monitor mode — 2.4 GHz | Verified |
| Internal Wi-Fi monitor mode — 5 GHz | Verified |
| Wi-Fi channel switching | Verified |
| Radiotap and RSSI | Verified |
| USB HID keyboard | Bidirectional communication verified |
| USB HID mouse | Enumeration verified |
| USB CD-ROM | Verified |
| USB Mass Storage | Read-only operation verified |
| RNDIS | Bidirectional connectivity verified, stability limited |
| Concurrent USB functions and ADB | Verified |
| Android Bluetooth | Verified |
| OverlayFS and tmpfs | Verified |
| Mount and network namespaces | Verified |

## Known limitations

- Returning from Wi-Fi monitor mode to managed mode may require a reboot.
- Wireless frame transmission has not been confirmed.
- Switching from CD-ROM to Mass Storage may require a reboot.
- RNDIS exhibited packet loss during reverse-direction testing.
- USB mouse movement and writable Mass Storage have not been tested.
- Bluetooth controllers are currently unavailable to Kali BlueZ.
- SELinux Enforcing compatibility remains unverified.
- Installer validation is pending.

## Development and validation

The project focuses on adapting and testing the existing LG V30 kernel for a modern Android environment.

Development includes KernelSU Next integration, Qualcomm WLAN diagnostics, compatibility changes, kernel configuration analysis and hardware regression testing.

A clean control build completed successfully. All ten device trees were reproduced with byte-for-byte identical results. The complete rebuilt kernel was not binary-identical to the hardware-tested image.

The consolidated source snapshot has been validated at file level but has not undergone a separate compilation test.

See [BUILD.md](BUILD.md) for build instructions and technical details.

## Upstream projects

- [LineageOS — LG MSM8998 kernel](https://github.com/LineageOS/android_kernel_lge_msm8998)
- [KernelSU Next](https://github.com/KernelSU-Next/KernelSU-Next)
- [Kali NetHunter](https://www.kali.org/nethunter/)

The original copyright notices, upstream attribution and license files are retained. Individual components remain subject to their respective licenses. Some legacy license details remain under review.

## Maintainer

**n0hum4n**

AI-assisted development and diagnostics using Codex and ChatGPT, with manual hardware testing and validation by the maintainer.

## Project status

Experimental development project. Not currently an officially supported Kali NetHunter device.

Last hardware validation: December 13, 2026.
