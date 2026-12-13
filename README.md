# Tecno Spark 10C (KI5k): unlock, GSI and fixes

Unlock the bootloader, flash an Android GSI, root it and fix what breaks.

**Download:** [Latest release](../../releases/latest) | [v1.9.1](../../releases/tag/v1.9.1)

> **Warning:** this voids your warranty, erases data and can brick your phone. You do it at your own risk. Read [MRST-AGREEMENT](unisoc-tools/MRST-AGREEMENT.md).

## Tested on
Tecno Spark 10C KI5k (Unisoc T606 / UMS9230, UFS), stock build `KI5k-F065ABCDEAgAh-S-GL-20241211V618`, EvoX 12.4 GSI (Android 17).

## You need
- A Windows PC or VM for MRST and the SPRD driver
- `adb` and `fastboot` (platform-tools)
- A GSI image (arm64 A/B, GApps if you want Google apps)
- [Magisk](https://github.com/topjohnwu/Magisk/releases)
- A full backup of your data

## 1. Unlock the bootloader
1. Install the SPRD driver (see [unisoc-tools](unisoc-tools/)). Run `MRST_Loader_UniSoc.exe` **first**, then the main MRST exe.
2. Select the chip **Tiger_T606_64 / UMS9230-AA**. Do **not** pick T616.
3. FDL1 base `0x65000800`, FDL2 base `0x9EFFFE00`.
4. TODO: exact MRST unlock steps.
5. Read back `boot_a` and keep a copy somewhere safe.

## 2. Flash the GSI
There is no room for a second slot, so **stock HiOS is replaced**. Never touch `vendor`.

```
adb reboot fastboot
fastboot delete-logical-partition product_a
fastboot delete-logical-partition product_b
fastboot delete-logical-partition system_ext_a
fastboot delete-logical-partition system_ext_b
fastboot erase system_a
fastboot flash system_a your-gsi.img
```
Then factory reset from recovery and boot.

To update the GSI later, you only need the last two commands.

## 3. Root
1. Install the Magisk app and patch the `boot_a` image you read back (`init_boot_a` is empty on this phone).
2. Flash it:
```
adb reboot bootloader
fastboot flash boot_a magisk_patched.img
fastboot reboot
```
3. In Magisk, allow **Shell** under Superuser.

## 4. Install sprd utilities
Download the zip from the [latest release](../../releases/latest), then:

```
adb push sprd_utilities-v1_9_1-rolling.zip /sdcard/Download/
adb shell "/debug_ramdisk/su -c 'magisk --install-module /sdcard/Download/sprd_utilities-v1_9_1-rolling.zip'"
adb reboot
```

| Fix | Source |
| --- | --- |
| Incoming VoLTE calls | [ims](sprd-ki5k/ims/) |
| Real battery capacity | [sprd-batt](sprd-ki5k/sprd-batt/) |
| Video and camera recording (codec2) | [sprd-c2-seccomp](sprd-ki5k/sprd-c2-seccomp/) |
| Facebook Reels | [sprd-mali-fb/fix](sprd-ki5k/sprd-mali-fb/fix/) |

To build the zip yourself: `sh sprd-ki5k/build.sh`

## Tips
- No LTE after flashing (Umniah): pick the **Umniah NET** APN, not WAP.
- Video still crashes the phone: disable hardware decoding.
- No themed icons: add the battery widget, finish the EvoX setup, then open Wallpaper & style.

## Known issues
- Bluetooth can crash after repeated disconnects, sometimes taking Wi-Fi with it.
- The Umniah app does not open.
- VoLTE on SIM 2 is untested. No hold or call waiting.
