# OrangeFox Recovery Device Tree for Samsung Galaxy A05s

Device tree for building OrangeFox Recovery R12.0 for the Samsung Galaxy A05s (SM-A057F), codename `a05s`.

> ## ✅ Ready to flash
>
> **OrangeFox R12.0 is released. You do not need to build anything.**
>
> ### [⬇️ DOWNLOAD FROM RELEASES](https://github.com/alde7fx/android_device_samsung_a05s/releases/tag/R12.0-a05s)
>
> 1. Open the release page and download the `.tar` file under **Assets**.
> 2. Flash it in the **AP** slot with Odin.
> 3. Boot directly into recovery.
>
> Read the [Flashing guide](#flashing-guide) first. Unlocked bootloader and patched vbmeta are required. For **SM-A057F** only.

> **Status:** Release. All recovery features are working, including Ilitek and Himax touch.
>
> Note for builders: a fresh build from this tree has not been verified yet.

**The device tree files are on the [`fox_12.1`](https://github.com/alde7fx/android_device_samsung_a05s/tree/fox_12.1) branch.** The `main` branch holds this documentation.

---

## Table of contents

1. [About](#about)
2. [Device specifications](#device-specifications)
3. [Working features](#working-features)
4. [Changelog](#changelog)
5. [Repository layout](#repository-layout)
6. [Technical details](#technical-details)
7. [Building from source](#building-from-source)
8. [Lock screen fix](#lock-screen-fix)
9. [Flashing guide](#flashing-guide)
10. [First boot checklist](#first-boot-checklist)
11. [Troubleshooting](#troubleshooting)
12. [FAQ](#faq)
13. [Reporting bugs](#reporting-bugs)
14. [Contributing](#contributing)
15. [Credits](#credits)
16. [Disclaimer](#disclaimer)

---

## About

OrangeFox is a custom recovery based on TWRP, with its own interface and extra tools. A custom recovery replaces the stock Samsung recovery and lets you back up partitions, restore them, install ZIP packages, manage files and sideload over ADB.

This repository contains the device specific part that the OrangeFox build system needs for the Galaxy A05s: board configuration, product definition, prebuilt kernel images and the files placed into the recovery ramdisk. It does not contain the OrangeFox source code itself. You sync that separately, as described in [Building from source](#building-from-source).

The base of this tree is [PH0X1K/custom_recovery_samsung_a05s](https://github.com/PH0X1K/custom_recovery_samsung_a05s), a TWRP 12.1 tree for the same phone. The device files were then taken from the OrangeFox R12.0 `recovery.img` dated 13 September 2026.

## Device specifications

| Item | Value |
| --- | --- |
| Device | Samsung Galaxy A05s |
| Model | SM-A057F |
| Codename | a05s |
| SoC | Qualcomm Snapdragon 680 |
| Board platform | bengal |
| GPU | Adreno 610 |
| Architecture | arm64 (with 32-bit support) |
| Display | 1080 x 2400 |
| Recovery partition | 100663296 bytes, dedicated |
| Boot image header | version 2 |
| Dynamic partitions | yes (super) |
| Source branch | fox_12.1 |

Only the SM-A057F is listed as supported. Other variants have not been confirmed by the maintainer. Do not flash this on another model without checking first.

## Working features

- [x] Recovery boots
- [x] Ilitek touchscreen
- [x] Himax touchscreen
- [x] Vibration / haptic feedback
- [x] Pattern, PIN and password decryption
- [x] Home and Back cannot skip the decryption screen
- [x] ADB and ADB sideload
- [x] MTP file transfer
- [x] USB OTG and SD card
- [x] Backup and restore

## Changelog

### R12.0 (13 September 2026 base build)

- Fixed pattern decryption by correcting the qseecom heap permission
- Fixed ADB sideload
- Fixed vibration (thanks @SlingShotTheHot)
- Fixed the Ilitek touchscreen (thanks @SlingShotTheHot)

### Lock screen update

- Home and Back no longer skip the boot decryption screen
- Home and Back still work when decryption is opened from the menu

## Repository layout

These paths are on the `fox_12.1` branch.

| Path | Contents |
| --- | --- |
| `BoardConfig.mk` | Board, kernel, partition and TWRP flags |
| `device.mk` | Packages, libraries and API levels |
| `twrp_a05s.mk` | Product definition and model name |
| `AndroidProducts.mk` | Lunch target list |
| `vendorsetup.sh` | OrangeFox build variables |
| `vendor.prop` | Vendor properties |
| `twrp.dependencies` | Extra dependencies |
| `prebuilt/kernel` | Prebuilt kernel image |
| `prebuilt/dtb.img` | Device tree blob |
| `prebuilt/dtbo.img` | Device tree overlay |
| `recovery/root/` | Files copied into the recovery ramdisk |
| `patches/` | Lock screen fix for the theme |

## Technical details

### Boot image

| Parameter | Value |
| --- | --- |
| Page size | 4096 |
| Base | 0x00000000 |
| Kernel offset | 0x00008000 |
| Ramdisk offset | 0x02000000 |
| Tags offset | 0x01e00000 |
| DTB offset | 0x01f00000 |

The kernel command line sets `androidboot.selinux=permissive`. This is common for recovery images, but keep it in mind when you review the security of the build.

### Kernel

The kernel is prebuilt. No kernel source is compiled during the recovery build. If you replace `prebuilt/kernel`, you must also replace the kernel modules in `recovery/root/lib/modules`, because modules built for a different kernel will usually fail to load.

### Module loading

Kernel modules are loaded at boot by `system/bin/a05s_modules.sh`, which is started from `init.recovery.qcom.rc`. The list of modules is in `system/etc/a05s_modules.txt`. Touch modules are stored separately in `vendor/lib/modules/touch`, and touch firmware is in `vendor/firmware`.

### Touchscreen

The Galaxy A05s ships with different touch panels. The image carries drivers and firmware for Ilitek and Himax panels, and also has a Chipone path. Ilitek and Himax are reported working.

### Vibration

Vibration uses the `leds-qpnp-vibrator-ldo` kernel module.

### Decryption

Decryption of the data partition uses `qseecomd`, the KeyMint service and the Gatekeeper service, together with the libraries in `system/lib64/a05s`. These files are tied to the firmware they came from. A major firmware update may change how encryption behaves.

## Building from source

Building is optional. If you only want to use the recovery, download it from [Releases](https://github.com/alde7fx/android_device_samsung_a05s/releases).

### Requirements

- A 64-bit Linux machine. A recent Ubuntu release is a common choice.
- At least 45 GB of free disk space
- The standard Android build dependencies
- A stable internet connection, because the source download is large

Read the [official OrangeFox build guide](https://wiki.orangefox.tech/dev/building) before you start. Do not run the sync script as root.

### Step 1: sync the OrangeFox sources

```bash
mkdir -p ~/OrangeFox_sync
cd ~/OrangeFox_sync
git clone https://gitlab.com/OrangeFox/sync.git
cd sync
./orangefox_sync.sh --branch 12.1 --path ~/fox_12.1
```

### Step 2: clone this device tree

```bash
cd ~/fox_12.1
git clone -b fox_12.1 https://github.com/alde7fx/android_device_samsung_a05s.git device/samsung/a05s
```

### Step 3: apply the lock screen fix

See [Lock screen fix](#lock-screen-fix).

### Step 4: build

```bash
source build/envsetup.sh
lunch twrp_a05s-eng
mka adbd recoveryimage
```

The image is expected at `out/target/product/a05s/recovery.img`.

## Lock screen fix

In the original build, pressing Home or Back on the boot decryption screen closed that screen and opened the recovery menu without a password. The data partition stayed encrypted, but the menu was reachable.

`patches/lockscreen-home-back.patch` shows the change made to `twres/pages/mount.xml` and `twres/pages/templates/templates.xml`. The theme lives in the OrangeFox recovery source, not in this device tree. If the patch paths do not match your source, apply the same changes by hand.

This fix only covers the buttons on screen. It is not a full security barrier. ADB and reflashing through Odin are separate paths.

## Flashing guide

### Before you start

- The bootloader must be unlocked. Unlocking erases all data.
- You need a patched vbmeta.
- Back up your photos, documents and other important data to a computer.
- Charge the battery to at least 50 percent.
- Have the stock firmware for your model ready in case you need to restore.

### Steps

1. Download the `.tar` file from the [release page](https://github.com/alde7fx/android_device_samsung_a05s/releases/tag/R12.0-a05s). If you built the image yourself, pack it: `tar -cf OrangeFox_a05s.tar recovery.img`
2. Power off the phone.
3. Hold Volume Up and Volume Down, then connect the USB cable to enter Download mode.
4. Open Odin on the computer and wait for the phone to be detected.
5. Put the `.tar` file in the **AP** slot.
6. Disable **Auto Reboot** in the Odin options.
7. Press Start and wait until Odin shows PASS.
8. Force restart the phone, then boot directly into recovery: with the USB cable connected to the computer, hold Volume Up and Power.

Booting directly into recovery matters. If the stock system boots first, it may replace the custom recovery.

## First boot checklist

After flashing, check these before you rely on the recovery:

- Touch responds across the whole screen
- Vibration works when you press buttons
- The correct pattern, PIN or password unlocks the data
- A wrong one is rejected
- `adb devices` shows the phone
- A small backup completes without errors

## Troubleshooting

**Touch does not respond.** Your phone may have a panel that was not covered. Connect with ADB, run `dmesg`, and look for touch driver messages.

**Decryption fails.** Make sure you enter the same pattern or password that you use in Android. Check the recovery log in `/tmp/recovery.log`.

**Data shows strange file names.** The data partition is still encrypted. Decrypt it before you copy or back up files.

**The phone returns to stock recovery.** Flash again and boot straight into recovery before Android starts.

**Odin reports FAIL.** Check that the bootloader is unlocked, that you used the AP slot, and that the cable and USB port work reliably.

**The phone does not boot.** Enter Download mode and restore the stock firmware for your exact model.

## FAQ

**Will this erase my data?** Flashing the recovery alone is not meant to erase data, but unlocking the bootloader does. Always back up first.

**Does it trip Knox?** Installing unofficial software can trip Knox permanently and affect features that depend on it.

**Can I use it on SM-A057G or SM-A057M?** They are not listed as supported here. Test results from owners are welcome.

**Can I build it on a phone?** Building needs a Linux machine with plenty of disk space. A phone is not suitable.

## Reporting bugs

Open an issue in this repository and include:

- Your exact model number and firmware version
- The recovery version
- The steps that cause the problem
- `/tmp/recovery.log`, and the output of `dmesg` if the problem is hardware related

Remove personal information from logs before you post them.

## Contributing

1. Fork this repository.
2. Create a branch from `fox_12.1`.
3. Make one change per commit and describe it clearly.
4. Test on a real device.
5. Open a pull request and say what you tested.

## Credits

- [@alde7fx](https://github.com/alde7fx): maintainer
- @SlingShotTheHot: vibration and Ilitek touch fixes
- [PH0X1K](https://github.com/PH0X1K), FathanIhdhar296, TheNoobDevs, jokonotobot0: base device tree
- The OrangeFox Recovery and TWRP teams

## Disclaimer

Flashing a custom recovery can brick your device, trip Knox and void your warranty. The maintainer and contributors are not responsible for damage or data loss. You do this at your own risk.
