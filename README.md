# OrangeFox Recovery Device Tree for Samsung Galaxy A05s

Device tree for building OrangeFox Recovery for the Samsung Galaxy A05s (SM-A057F).

> **Status:** Release. All recovery features are working, including Ilitek and Himax touch.
>
> Note for builders: a fresh build from this tree has not been verified yet.

**The device tree files are on the [`fox_12.1`](https://github.com/alde7fx/android_device_samsung_a05s/tree/fox_12.1) branch.**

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

## Working features

- [x] Recovery boots
- [x] Ilitek touchscreen
- [x] Himax touchscreen
- [x] Vibration
- [x] Pattern / PIN / password decryption
- [x] Home and Back cannot skip the decryption screen
- [x] ADB and ADB sideload
- [x] MTP, USB OTG and SD card
- [x] Backup and restore

## Building

Sync the sources:

```bash
git clone https://gitlab.com/OrangeFox/sync.git
cd sync
./orangefox_sync.sh --branch 12.1 --path ~/fox_12.1
```

Clone this tree and build:

```bash
cd ~/fox_12.1
git clone -b fox_12.1 https://github.com/alde7fx/android_device_samsung_a05s.git device/samsung/a05s
source build/envsetup.sh
lunch twrp_a05s-eng
mka adbd recoveryimage
```

Apply `patches/lockscreen-home-back.patch` to the OrangeFox theme before building.

## Flashing

Requirements: unlocked bootloader and a patched vbmeta. Back up your data first.

1. Pack the image: `tar -cf OrangeFox_a05s.tar recovery.img`
2. Boot the phone into Download mode.
3. In Odin, put the tar in the AP slot and disable Auto Reboot.
4. Flash, then boot directly into recovery.

## Credits

- [@alde7fx](https://github.com/alde7fx): maintainer
- @SlingShotTheHot: vibration and Ilitek touch fixes
- [PH0X1K](https://github.com/PH0X1K), FathanIhdhar296, TheNoobDevs, jokonotobot0: base device tree
- OrangeFox Recovery and TWRP teams

## Disclaimer

Flashing custom recovery can brick your device, trip Knox and void your warranty. You do this at your own risk.
