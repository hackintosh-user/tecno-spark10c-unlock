#!/bin/sh
# Rebuilds imsd.jar and app.apk from the sources here.
# Needs: javac (JDK 8+), dx, apktool, zipalign, apksigner, zip, an android.jar (API 23+)
# Usage: KS=/path/outside/repo/your.keystore KS_PASS=... KS_ALIAS=key sh build.sh
set -e
cd "$(dirname "$0")"
: "${KS:?set KS to your keystore}" "${KS_PASS:?set KS_PASS}" "${ANDROID_JAR:?set ANDROID_JAR}"
W=$(mktemp -d)
mkdir "$W/stubs" "$W/classes"
javac -source 8 -target 8 -nowarn -cp "$ANDROID_JAR" -d "$W/stubs" daemon/stubs/*.java
javac -source 8 -target 8 -nowarn -cp "$ANDROID_JAR:$W/stubs" -d "$W/classes" daemon/ImsDaemon.java
dx --dex --output="$W/classes.dex" "$W/classes"
(cd "$W" && zip -q new.jar classes.dex)
apktool b -o "$W/unsigned.apk" app
zipalign -f -p 4 "$W/unsigned.apk" "$W/aligned.apk"
apksigner sign --ks "$KS" --ks-pass env:KS_PASS --ks-key-alias "${KS_ALIAS:-key}" --out "$W/app.apk" "$W/aligned.apk"
cp "$W/new.jar" imsd.jar
cp "$W/app.apk" app.apk
rm -rf "$W" app/build
