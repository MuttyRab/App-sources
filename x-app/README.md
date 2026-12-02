# X app for Qin F21 Pro

A light Android wrapper around mobile x.com, built for the same small phone as
the Code app (branch `code-f21pro`). Download:
https://github.com/MuttyRab/App-sources/raw/x-f21pro/X-F21Pro.apk

Package `lite.x.qin`, Android 8+, signed with its own key (kept in the project
files, `x-app/signing/`). Every release must use that key, bump `version.txt`
and `MainActivity.VERSION`, and replace `X-F21Pro.apk` at the same link.

## What it carries over from the Code app

| Code app feature | In the X app |
| --- | --- |
| One page kept loaded, no reloads on rotate or app switch | Same |
| Keep loaded in background (quiet notification) | Same, menu toggle |
| Keyboard lifts the page so the text box stays visible, or shrinks the page | Same, menu toggle |
| Back key closes an open menu or popup first, then goes back | Same, tuned to X's popup layer; one Escape only so it can't also close a post you're writing |
| Long-press Back or Menu key opens the app menu | Same |
| Text size, layout width | Same |
| Smooth mode (no blur, lighter drawing) | X's blurred top and bottom bars get a solid colour instead |
| Block trackers (faster) | X's ad and analytics hosts and X's usage logging |
| Status bar colour follows the page | Follows X's Light, Dim and Lights out themes |
| Share and copy buttons go to Android | X's "Copy link" and "Share post" |
| Uploads, downloads, outside links open in the browser | Same; multi-select photos and videos |
| Recover from a crashed or frozen page, offline pill, tap to retry | Same |
| Old WebView warning, reset site data, about | Same |
| Copy page layout (send to Claude to fix a page) | Same, also lists X's test ids |
| Share text into the app, home-screen shortcuts, open links in the app | Shared text opens a new post; shortcuts for Home, Search, Notifications, Messages, Post; x.com and twitter.com links open here |

Rule kept from Code 1.44 (menus vanished): page tweaks never touch X's popup
layer (`#layers`) or anything with a menu, dialog, listbox or presentation role.

## New for X

- Full-screen video (landscape allowed while full screen), no grey poster flash,
  videos pause when you leave the app, autoplay off by default (menu toggle).
- Links X opens "in a new tab" (including t.co) go to the browser and the X page
  underneath stays where it was.
- Alerts for new notifications while the app is in the background, read from the
  unread count X shows in its tab title (checked about once a minute; needs
  "Keep loaded in background").
- Sign in with Google or Apple (1.1): their sign-in opens in a window over X that
  presents itself to Google as the phone's regular Chrome (the "in-app" mark is
  removed only in that window), then hands the sign-in back to X. Google can
  still refuse if it detects the app another way.
- Go to… accepts @name, an x.com link, or search words.

## Not carried over (claude.ai only)

Offline saved copies and the offline send queue, the native model and effort
picker, usage card, approval-card resizing, pinned-card release, fade/mask
removal and the small-screen layout repair. X's mobile site already fits small
screens and needs a connection for everything.

## Building

`x-app/build.sh` (needs Java 17+, Python 3, curl). It uses only Maven Central:
Robolectric's android-all jar to compile, dalvik-dx to make the dex, apksig to
sign. `tools/mkres.py` writes the binary manifest and resources directly, since
aapt2 lives on Google's download server.

    XAPP_KEYSTORE=.../x-app.p12 XAPP_KEYPASS="$(cat .../x-app.pass)" x-app/build.sh
