#!/usr/bin/env bash
# Rebuilds Code-F21Pro.apk from the smali in code-app/smali (Maven Central only).
#
#   CODE_KEYSTORE=/path/code-app.p12 CODE_KEYPASS=... ./code-app/build.sh
#
# The app's Java/JS was recovered from the 1.44 APK with baksmali; the page
# helper scripts live as string constants in smali/lite/code/qin/MainActivity.smali
# (LAYOUT_JS field, the ";w.__qVer=" page script) and MainActivity$5.smali.
# base/AndroidManifest.xml is binary: bump versionCode/versionName by hand
# (see README) together with version.txt and VERSION in MainActivity.smali.
# Every release must use the same key or the phone refuses the update.
set -euo pipefail
cd "$(dirname "$0")"
HERE=$PWD
SDK=${CODE_SDK:-$HERE/.sdk}; mkdir -p "$SDK"
M=https://repo1.maven.org/maven2
fetch() { [ -s "$SDK/$(basename $1)" ] || curl -sSfL -o "$SDK/$(basename $1)" "$M/$1"; }
for j in org/smali/smali/2.5.2/smali-2.5.2.jar org/smali/dexlib2/2.5.2/dexlib2-2.5.2.jar \
  org/smali/util/2.5.2/util-2.5.2.jar org/antlr/antlr-runtime/3.5.2/antlr-runtime-3.5.2.jar \
  org/antlr/stringtemplate/3.2.1/stringtemplate-3.2.1.jar antlr/antlr/2.7.7/antlr-2.7.7.jar \
  com/beust/jcommander/1.64/jcommander-1.64.jar com/google/guava/guava/27.1-android/guava-27.1-android.jar \
  com/android/tools/build/apksig/2.3.0/apksig-2.3.0.jar; do fetch $j; done
CP=$(ls "$SDK"/*.jar | tr '\n' :)
unset JAVA_TOOL_OPTIONS _JAVA_OPTIONS || true
OUT=$HERE/.build; rm -rf "$OUT"; mkdir -p "$OUT/apk" "$OUT/tools"
cp -r base/. "$OUT/apk/"
java -cp "$CP" org.jf.smali.Main a -o "$OUT/apk/classes.dex" --api 26 smali
python3 -I tools/zipapk.py "$OUT/unsigned.apk" "$OUT/apk"
javac -nowarn -cp "$SDK/apksig-2.3.0.jar" -d "$OUT/tools" tools/Sign.java
java --add-exports java.base/sun.security.x509=ALL-UNNAMED --add-exports java.base/sun.security.pkcs=ALL-UNNAMED --add-exports java.base/sun.security.util=ALL-UNNAMED -cp "$OUT/tools:$SDK/apksig-2.3.0.jar" Sign "${CODE_KEYSTORE:?}" "${CODE_KEYPASS:?}" "${CODE_KEYALIAS:-codeapp}" \
  "$OUT/unsigned.apk" ../Code-F21Pro.apk
echo "Built Code-F21Pro.apk $(cat version.txt)"
