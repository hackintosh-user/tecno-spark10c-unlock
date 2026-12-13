# IMS / VoLTE incoming call patch

The stock Unisoc IMS HAL (`vendor.sprd.hardware.radio.ims`) does not match what GSIs expect, so incoming VoLTE calls never ring. This patch listens to the Unisoc HAL and hands calls to Android's Phone app.

- `imsd.jar`: root daemon that talks to the HAL
- `app.apk`: call account, call UI and VoLTE badge (`me.ki5k.imsui`)
- `SprdImsLabel.apk`: overlay for the IMS status label

## Sources

- `daemon/`: `ImsDaemon.java` and the hidden Android class stubs
- `app/`: apktool project (smali) decompiled from the v1.8 `app.apk`

`sh build.sh` rebuilds both. Signing with your own key means uninstalling the old app once. The keystore is not part of this repo.

Limits: no hold or call waiting. SIM slot 2 is untested.
