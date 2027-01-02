# OrangeFox Recovery Device Tree for Samsung Galaxy A05s

Device tree for building OrangeFox Recovery for the Samsung Galaxy A05s (SM-A057F).

> **Status:** draft. This tree has not been build-tested yet.

## Device specifications

| Item | Value |
| --- | --- |
| Device | Samsung Galaxy A05s |
| Model | SM-A057F |
| Codename | a05s |
| SoC | Qualcomm Snapdragon 680 (bengal) |
| Architecture | arm64 |
| Display | 1080 x 2400 |
| Recovery partition | 100663296 bytes (dedicated) |
| Boot image header | v2 |
| Source branch | fox_12.1 |

## What comes from where

The base is [PH0X1K/custom_recovery_samsung_a05s](https://github.com/PH0X1K/custom_recovery_samsung_a05s), a TWRP 12.1 tree.

Taken from the OrangeFox R12.0 `recovery.img` dated 13 September 2026:

- Prebuilt kernel, DTB and DTBO
- Kernel cmdline
- Kernel modules and touch firmware
- Module loading scripts and init files
- Decryption binaries and libraries

## Features in the source image

These files or changes are present in the image. Test each one after building.

- Decryption support (qseecomd, KeyMint, Gatekeeper)
- ADB sideload fix
- Ilitek touchscreen driver and firmware
- Himax and Chipone touch paths
- Vibration module (`leds-qpnp-vibrator-ldo`)

## Repository layout

| Path | Contents |
| --- | --- |
| `BoardConfig.mk` | Board, kernel, partition and TWRP flags |
| `device.mk` | Packages and dependencies |
| `twrp_a05s.mk` | Product definition |
| `vendorsetup.sh` | OrangeFox build variables |
| `prebuilt/` | Kernel, DTB, DTBO |
| `recovery/root/` | Files copied into the recovery ramdisk |
| `patches/` | Lock screen fix for the theme |

## Requirements

- A Linux build machine with the Android build dependencies
- At least 45 GB of free disk space
- See the [OrangeFox build guide](https://wiki.orangefox.tech/dev/building)

## Building

Sync the sources:

```bash
git clone https://gitlab.com/OrangeFox/sync.git
cd sync
./orangefox_sync.sh --branch 12.1 --path ~/fox_12.1
```

Clone this tree:

```bash
cd ~/fox_12.1
git clone -b fox_12.1 https://github.com/alde7fx/android_device_samsung_a05s.git device/samsung/a05s
```

Apply the lock screen fix (see below), then build:

```bash
source build/envsetup.sh
lunch twrp_a05s-eng
mka adbd recoveryimage
```

The output is expected in `out/target/product/a05s/`.

## Lock screen fix

Without this fix, Home or Back on the boot decryption screen skips to the recovery menu without a password. Data stays encrypted.

`patches/lockscreen-home-back.patch` is a diff of `twres/pages/mount.xml` and `twres/pages/templates/templates.xml` from the built image. The theme lives in the OrangeFox recovery source, so apply the same changes there by hand if the paths do not match.

## Flashing

Requirements: unlocked bootloader and a patched vbmeta. Back up your data first.

1. Pack the image: `tar -cf OrangeFox_a05s.tar recovery.img`
2. Boot the phone into Download mode.
3. In Odin, put the tar in the AP slot and disable Auto Reboot.
4. Flash, then boot directly into recovery.

## Test checklist

- [ ] Recovery boots
- [ ] Touch works
- [ ] Vibration works
- [ ] Pattern / PIN / password decryption works
- [ ] Home and Back cannot skip the decryption screen
- [ ] ADB and ADB sideload work
- [ ] MTP, USB OTG and SD card work
- [ ] Backup and restore work

## Credits

- [@alde7fx](https://github.com/alde7fx): maintainer
- @SlingShotTheHot: vibration and Ilitek touch fixes
- [PH0X1K](https://github.com/PH0X1K), FathanIhdhar296, TheNoobDevs, jokonotobot0: base device tree
- OrangeFox Recovery and TWRP teams

## Disclaimer

Flashing custom recovery can brick your device, trip Knox and void your warranty. You do this at your own risk.
