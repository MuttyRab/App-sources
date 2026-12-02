#!/usr/bin/env bash
# Builds X-F21Pro.apk without the Android SDK download server (only Maven Central).
#
#   XAPP_KEYSTORE=/path/x-app.p12 XAPP_KEYPASS=... ./x-app/build.sh
#
# The signing key must stay the same for every release, or phones refuse to
# install the update over the old app.
set -euo pipefail
cd "$(dirname "$0")"
HERE=$PWD
read -r VCODE VNAME < version.txt
grep -q "VERSION = \"$VNAME\"" src/lite/x/qin/MainActivity.java || {
  echo "MainActivity.VERSION does not match version.txt ($VNAME)" >&2; exit 1; }

SDK=${XAPP_SDK:-$HERE/.sdk}
mkdir -p "$SDK"
M=https://repo1.maven.org/maven2
fetch() { [ -s "$SDK/$1" ] || curl -sSfL -o "$SDK/$1" "$2"; }
fetch android-all.jar $M/org/robolectric/android-all/14-robolectric-10818077/android-all-14-robolectric-10818077.jar
fetch dx.jar $M/com/jakewharton/android/repackaged/dalvik-dx/16.0.1/dalvik-dx-16.0.1.jar
fetch apksig.jar $M/com/android/tools/build/apksig/2.3.0/apksig-2.3.0.jar

OUT=$HERE/.build
rm -rf "$OUT" && mkdir -p "$OUT/classes" "$OUT/apk/assets" "$OUT/tools"
unset JAVA_TOOL_OPTIONS _JAVA_OPTIONS || true

javac -nowarn -Xlint:-options --release 8 -encoding UTF-8 -cp "$SDK/android-all.jar" \
  -d "$OUT/classes" $(find src -name '*.java')
(cd "$OUT/classes" && java -cp "$SDK/dx.jar" com.android.dx.command.Main --dex \
  --min-sdk-version=26 --output="$OUT/apk/classes.dex" .)
python3 -I tools/mkres.py "$OUT/apk" "$VCODE" "$VNAME"
cp assets/*.js "$OUT/apk/assets/"
python3 -I tools/zipapk.py "$OUT/unsigned.apk" "$OUT/apk"

javac -nowarn -cp "$SDK/apksig.jar" -d "$OUT/tools" tools/Sign.java
java --add-exports java.base/sun.security.x509=ALL-UNNAMED --add-exports java.base/sun.security.pkcs=ALL-UNNAMED --add-exports java.base/sun.security.util=ALL-UNNAMED \
  -cp "$OUT/tools:$SDK/apksig.jar" Sign "${XAPP_KEYSTORE:?set XAPP_KEYSTORE}" \
  "${XAPP_KEYPASS:?set XAPP_KEYPASS}" "${XAPP_KEYALIAS:-xapp}" "$OUT/unsigned.apk" ../X-F21Pro.apk
echo "Built X-F21Pro.apk $VNAME ($VCODE)"
