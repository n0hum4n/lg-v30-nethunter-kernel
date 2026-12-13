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
| Wireless frame transmission | Unverified |
| USB HID keyboard | Verified |
| USB HID mouse | Enumeration verified |
| USB CD-ROM | Verified |
| USB Mass Storage | Read/write verified |
| RNDIS | Verified with limitations |
| Concurrent USB functions and ADB | Verified |
| Android Bluetooth | Verified |
| OverlayFS and tmpfs | Verified |
| Mount and network namespaces | Verified |

## Known limitations

- Returning from Wi-Fi monitor mode to managed mode may require a reboot.
- Internal Bluetooth is currently unavailable to Kali BlueZ.
- SELinux Enforcing compatibility remains unverified.
- USB mode switching and RNDIS stability have known limitations.

See [BUILD.md](BUILD.md) for technical details.

## Upstream projects

- [LineageOS — LG MSM8998 kernel](https://github.com/LineageOS/android_kernel_lge_msm8998)
- [KernelSU Next](https://github.com/KernelSU-Next/KernelSU-Next)
- [Kali NetHunter](https://www.kali.org/nethunter/)

The original copyright notices, upstream attribution and license files are retained. Individual components remain subject to their respective licenses. Some legacy license details remain under review.

## Maintainer

**n0hum4n**

AI-assisted kernel development, debugging and technical research.

AI tools:

- OpenAI Codex
- ChatGPT
- Locally hosted Qwen4 Uncensored

Manual hardware testing and validation performed by the maintainer.

## Project status

Experimental development project. Not currently an officially supported Kali NetHunter device.

The consolidated source tree has been successfully compiled and boot-tested on the LG V30 H930DS.

Android boot, Wi-Fi connectivity, ADB, KernelSU Next root access and Kali chroot were verified on the rebuilt kernel. Other hardware validation results refer to the previous tested build.

Last hardware validation: December 13, 2026.
