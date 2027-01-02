<p align="center">
  <img src="images/banner.png" alt="ALDE7FX Recovery" width="100%">
</p>

<h1 align="center"><img src="images/icons/fox.svg" width="32" alt=""> OrangeFox Recovery for Samsung Galaxy A05s (SM-A057F): Download and Flash</h1>

<p align="center">
  Download <b>OrangeFox R12.0</b>, a TWRP based custom recovery for the <b>Samsung Galaxy A05s</b> (SM-A057F, codename <code>a05s</code>, Snapdragon 680).<br>
  This repository also holds the device tree.
</p>

<p align="center">
  <a href="https://github.com/ptindokomisi-cloud/orangefox_device_samsung_a05s/releases/tag/R12.0-a05s"><img src="https://img.shields.io/badge/DOWNLOAD-OrangeFox_R12.0-ff7a00?style=for-the-badge&labelColor=1f1f1f&logo=data:image/svg%2Bxml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgc3Ryb2tlPSJ3aGl0ZSIgc3Ryb2tlLXdpZHRoPSIyLjUiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIgc3Ryb2tlLWxpbmVqb2luPSJyb3VuZCI%2BPHBhdGggZD0iTTEyIDN2MTJNNiAxMGw2IDYgNi02TTQgMjFoMTYiLz48L3N2Zz4%3D" alt="Download OrangeFox R12.0" height="48"></a>
</p>

<p align="center">
  <a href="https://github.com/ptindokomisi-cloud/orangefox_device_samsung_a05s/releases"><img src="https://img.shields.io/github/downloads/ptindokomisi-cloud/orangefox_device_samsung_a05s/total?style=flat-square&color=2ea44f&label=downloads" alt="Downloads"></a>
  <a href="https://github.com/ptindokomisi-cloud/orangefox_device_samsung_a05s/stargazers"><img src="https://img.shields.io/github/stars/ptindokomisi-cloud/orangefox_device_samsung_a05s?style=flat-square&color=yellow" alt="Stars"></a>
  <img src="https://img.shields.io/badge/device-a05s-1428a0?style=flat-square&logo=samsung&logoColor=white" alt="Device a05s">
  <img src="https://img.shields.io/badge/SoC-Snapdragon_680-3253dc?style=flat-square&logo=qualcomm&logoColor=white" alt="Snapdragon 680">
</p>

<p align="center">
  <a href="#preview"><b>Preview</b></a> &nbsp;•&nbsp;
  <a href="#supported-models"><b>Models</b></a> &nbsp;•&nbsp;
  <a href="#how-to-flash"><b>Flash</b></a> &nbsp;•&nbsp;
  <a href="#working-features"><b>Features</b></a> &nbsp;•&nbsp;
  <a href="#troubleshooting"><b>Help</b></a> &nbsp;•&nbsp;
  <a href="#build-from-source"><b>Build</b></a> &nbsp;•&nbsp;
  <a href="https://github.com/ptindokomisi-cloud/orangefox_device_samsung_a05s/tree/fox_12.1"><b>Source</b></a>
</p>

**Bahasa Indonesia:** Download OrangeFox Recovery (berbasis TWRP) untuk Samsung Galaxy A05s SM-A057F, lengkap dengan cara flash lewat Odin. **Wajib flash vbmeta disable sebelum pasang recovery.**

> **Status:** Tested on all supported models, no known issues.

> [!WARNING]
> **For the supported models below only.** Requires an unlocked bootloader (unlocking erases all data) and a disabled vbmeta. Flash at your own risk.

---

<a name="preview"></a>

## <img src="images/icons/image.svg" width="24" alt=""> Preview

<table align="center">
  <tr>
    <td align="center"><img src="images/1-about.png" width="260" alt="About"><br><b>About</b></td>
    <td align="center"><img src="images/2-files.png" width="260" alt="Files"><br><b>Files</b></td>
    <td align="center"><img src="images/3-settings.png" width="260" alt="Settings"><br><b>Settings</b></td>
  </tr>
  <tr>
    <td align="center"><img src="images/4-wipe.png" width="260" alt="Wipe"><br><b>Wipe</b></td>
    <td align="center"><img src="images/5-menu.png" width="260" alt="Menu"><br><b>Menu</b></td>
    <td align="center"><img src="images/6-backups.png" width="260" alt="Backups"><br><b>Backups</b></td>
  </tr>
</table>

<a name="working-features"></a>

## <img src="images/icons/check.svg" width="24" alt=""> Working features

<table align="center">
  <tr>
    <td align="center" width="200"><img src="images/icons/rocket.svg" width="32" alt=""><br><b>Recovery boot</b></td>
    <td align="center" width="200"><img src="images/icons/touch.svg" width="32" alt=""><br><b>Touch</b><br><sub>Ilitek and Himax</sub></td>
    <td align="center" width="200"><img src="images/icons/vibrate.svg" width="32" alt=""><br><b>Vibration</b></td>
    <td align="center" width="200"><img src="images/icons/lock.svg" width="32" alt=""><br><b>Decryption</b><br><sub>Pattern, PIN, password</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="images/icons/laptop.svg" width="32" alt=""><br><b>ADB and sideload</b></td>
    <td align="center"><img src="images/icons/plug.svg" width="32" alt=""><br><b>MTP and USB OTG</b></td>
    <td align="center"><img src="images/icons/sdcard.svg" width="32" alt=""><br><b>SD card</b></td>
    <td align="center"><img src="images/icons/folder.svg" width="32" alt=""><br><b>Backup and restore</b></td>
  </tr>
  <tr>
    <td align="center" colspan="4"><img src="images/icons/gear.svg" width="32" alt=""><br><b>Fastbootd</b><br><sub>Kernel flashing tested</sub></td>
  </tr>
</table>

Home and Back can no longer skip the boot decryption screen.

<a name="supported-models"></a>

## <img src="images/icons/phone.svg" width="24" alt=""> Supported models

| Model | Device |
| :---: | :--- |
| `SM-A057F` | Galaxy A05s |
| `SM-A057G` | Galaxy A05s |
| `SM-A057M` | Galaxy A05s |
| `SM-E145F` | Galaxy F14 4G |
| `SM-M145F` | Galaxy M14 4G |

<a name="how-to-flash"></a>

## <img src="images/icons/bolt.svg" width="24" alt=""> How to flash

**Before you start:** back up your data to a computer, charge to at least 50%, and have your stock firmware ready.

> [!CAUTION]
> **Disabled vbmeta is required.** Flash a `vbmeta` with verification disabled, made for your exact model and firmware, before installing the recovery. Without it the phone may refuse to boot the recovery or may bootloop. Disabling vbmeta can require a data wipe.

```mermaid
flowchart LR
    V[Flash disabled vbmeta] --> A[Download .tar] --> B[Download mode] --> C[Odin: AP slot] --> D[Boot to recovery]
```

1. Flash the disabled `vbmeta` `.tar` with Odin (**AP** slot) in Download mode.
2. Download the recovery `.tar` file under **Assets** on the [release page](https://github.com/ptindokomisi-cloud/orangefox_device_samsung_a05s/releases/tag/R12.0-a05s).
3. Power off the phone.
4. Hold Volume Up + Volume Down, then connect the USB cable (Download mode).
5. In Odin, put the recovery `.tar` file in the **AP** slot.
6. Disable **Auto Reboot**, press Start and wait for PASS.
7. Force restart, then hold Volume Up + Power with the USB cable connected.

> [!IMPORTANT]
> **Boot straight into recovery.** If Android starts first, it may replace the custom recovery.

**After flashing, check:** touch, vibration, that the correct pattern/PIN unlocks data and a wrong one is rejected, `adb devices`, and a small backup.

<a name="troubleshooting"></a>

## <img src="images/icons/wrench.svg" width="24" alt=""> Troubleshooting

<details>
<summary><b>Common problems</b></summary>

- **Touch does not respond:** your panel may not be covered. Run `dmesg` over ADB and look for touch driver messages.
- **Decryption fails:** use the same pattern or password as in Android. Check `/tmp/recovery.log`.
- **Strange file names in Data:** the partition is still encrypted. Decrypt it before copying or backing up.
- **Phone returns to stock recovery:** flash again and boot straight into recovery.
- **Odin reports FAIL:** check the bootloader is unlocked, you used the AP slot, and the cable and USB port work.
- **Phone does not boot:** check that the disabled vbmeta was flashed. If it still fails, enter Download mode and restore the stock firmware for your exact model.

</details>

<details>
<summary><b>FAQ</b></summary>

- **Will this erase my data?** Flashing the recovery alone is not meant to, but unlocking the bootloader does, and disabling vbmeta can require a wipe.
- **Does it trip Knox?** Unofficial software can trip Knox permanently.
- **Which models are supported?** See [Supported models](#supported-models).
- **Can I build on a phone?** No, you need a Linux machine.

</details>

<a name="build-from-source"></a>

## <img src="images/icons/build.svg" width="24" alt=""> Build from source

Building is optional. A fresh build from this tree has not been verified yet.

<details>
<summary><b>Build steps</b></summary>

Needs 64-bit Linux, at least 45 GB free space, Android build dependencies and a stable connection. Read the [OrangeFox build guide](https://wiki.orangefox.tech/dev/building) first. Do not run the sync script as root.

```bash
# 1. Sync OrangeFox sources
mkdir -p ~/OrangeFox_sync && cd ~/OrangeFox_sync
git clone https://gitlab.com/OrangeFox/sync.git
cd sync
./orangefox_sync.sh --branch 12.1 --path ~/fox_12.1

# 2. Clone this device tree
cd ~/fox_12.1
git clone -b fox_12.1 https://github.com/ptindokomisi-cloud/orangefox_device_samsung_a05s.git device/samsung/a05s

# 3. Apply the lock screen fix (see below), then build
source build/envsetup.sh
lunch twrp_a05s-eng
mka adbd recoveryimage
```

Output: `out/target/product/a05s/recovery.img`. To pack it for Odin: `tar -cf OrangeFox_a05s.tar recovery.img`

**Lock screen fix:** `patches/lockscreen-home-back.patch` changes `twres/pages/mount.xml` and `twres/pages/templates/templates.xml` in the OrangeFox theme. If the paths do not match, apply the changes by hand. It only covers on-screen buttons; ADB and Odin are separate paths.

</details>

<details>
<summary><b>Device specifications and technical details</b></summary>

| Item | Value |
| --- | --- |
| SoC / platform | Snapdragon 680 / bengal |
| GPU | Adreno 610 |
| Architecture | arm64 (with 32-bit support) |
| Display | 1080 x 2400 |
| Recovery partition | 100663296 bytes, dedicated |
| Boot image header | version 2 |
| Dynamic partitions | yes (super) |
| Page size / base | 4096 / 0x00000000 |
| Kernel / ramdisk offset | 0x00008000 / 0x02000000 |
| Tags / DTB offset | 0x01e00000 / 0x01f00000 |

- The kernel command line sets `androidboot.selinux=permissive`.
- The kernel is prebuilt. If you replace `prebuilt/kernel`, also replace the modules in `recovery/root/lib/modules`.
- Modules load through `system/bin/a05s_modules.sh` (list in `system/etc/a05s_modules.txt`). Touch modules are in `vendor/lib/modules/touch`, firmware in `vendor/firmware`. A Chipone path is also included.
- Vibration uses `leds-qpnp-vibrator-ldo`.
- Decryption uses `qseecomd`, KeyMint, Gatekeeper and `system/lib64/a05s`. A major firmware update may break it.
- Based on [PH0X1K/custom_recovery_samsung_a05s](https://github.com/PH0X1K/custom_recovery_samsung_a05s) (TWRP 12.1), with device files from the OrangeFox R12.0 `recovery.img` dated 13 September 2026.

</details>

<details>
<summary><b>Repository layout (<code>fox_12.1</code> branch)</b></summary>

| Path | Contents |
| --- | --- |
| `BoardConfig.mk` | Board, kernel, partition and TWRP flags |
| `device.mk` | Packages, libraries and API levels |
| `twrp_a05s.mk` | Product definition and model name |
| `AndroidProducts.mk` | Lunch target list |
| `vendorsetup.sh` | OrangeFox build variables |
| `vendor.prop` | Vendor properties |
| `twrp.dependencies` | Extra dependencies |
| `prebuilt/` | Kernel, DTB and DTBO |
| `recovery/root/` | Recovery ramdisk files |
| `patches/` | Lock screen fix |

</details>

<details>
<summary><b>Changelog</b></summary>

**R12.0** (13 September 2026 base build)
- Fixed pattern decryption (qseecom heap permission)
- Fixed ADB sideload
- Fixed vibration and Ilitek touch (thanks @SlingShotTheHot)
- Home and Back no longer skip the boot decryption screen, and still work when decryption is opened from the menu

</details>

<a name="bugs-and-contributing"></a>

## <img src="images/icons/bug.svg" width="24" alt=""> Bugs and contributing

[Open an issue](https://github.com/ptindokomisi-cloud/orangefox_device_samsung_a05s/issues) with your model and firmware, recovery version, steps to reproduce, and `/tmp/recovery.log` (plus `dmesg` for hardware problems). Remove personal data from logs.

For pull requests: branch from `fox_12.1`, one change per commit, test on a real device and say what you tested.

<a name="credits"></a>

## <img src="images/icons/heart.svg" width="24" alt=""> Credits

[@ptindokomisi-cloud](https://github.com/ptindokomisi-cloud) (maintainer) · [@SlingShotTheHot](https://github.com/SlingShotTheHot) (vibration and Ilitek touch) · [PH0X1K](https://github.com/PH0X1K), FathanIhdhar296, TheNoobDevs, jokonotobot0 (base device tree) · OrangeFox Recovery and TWRP teams

---

<p align="center"><sub>If this helped you, leave a <img src="images/icons/star.svg" width="14" alt="star"> on the repo.</sub></p>
