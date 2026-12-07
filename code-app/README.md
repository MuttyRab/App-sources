# Code app (claude.ai/code wrapper) for Qin F21 Pro

Download: https://github.com/MuttyRab/App-sources/raw/code-f21pro/Code-F21Pro.apk
Package `lite.code.qin`, Android 8+.

Source here is smali recovered from the 1.44 APK (the original Java was never
committed). Build with `code-app/build.sh`; the signing key is in the project
files under `code-app/signing/` (alias `codeapp`). 1.45 is the first release
signed with that key; 1.44 and earlier used a key that is lost, so going from
1.44 to 1.45 needs an uninstall once.

Bumping the version: edit version.txt, `VERSION` and "Code x.yy" in
MainActivity.smali, `w.__qVer` in the page script, and in base/AndroidManifest.xml
the UTF-16 string "1.45" plus the versionCode int (typed value 0x10 right after it
in the attribute list).

Rule: page tweaks never move, hide or restyle menus, popups or cards that the
user just opened (role=menu/dialog/listbox, Radix popper, vaul drawer, fixed
cards below the top bar). 1.44 lost menus; 1.45 fixed the upload card.

## 1.45
The "+" upload card vanished about a second after opening: the layout fixer
that frees screen space from pinned bars treated the card (a fixed panel inside
the page) as a pinned bar and un-pinned it, which dropped it out of view.
It now waits while you are tapping or while any menu or card is open, and only
un-pins bars that sit at the very top of the screen.
