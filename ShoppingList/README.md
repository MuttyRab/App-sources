# Shopping List

A keypad-first shopping list for the **Qin F21 Pro running DumberOS** (Android 14 GSI), built to stay readable and dense
with the phone's font size **and** display size turned all the way up (2.8" 480×640, about 246×328 dp at max display size).

## What it does

- Opens straight to the list you were last on, at the same spot.
- Lists: create, rename, copy, reorder, share, delete.
- Items: quantity and unit ("2 milk", "1.5 kg flour", "milk, eggs, bread" all work), aisle, price, note.
- Aisles: items sort themselves into aisles; set the aisle order to match your store; the app learns your changes.
- Check off: checked items drop into a collapsible **In cart** section (or stay in place, crossed out).
- Reorder: drag the ≡ handle, or with the keypad press **#**, pick **Move**, then ▲ ▼ and OK. Dropping under another aisle moves it there.
- Undo for deletes, sorting, unchecking and adds.
- Suggestions while typing, "Often bought" quick add, voice add (when the phone has a speech app).
- Share a list as text; paste or share text into the app to import it (its own share format round-trips).
- Backup and restore to a file. Home-screen widget with tap-to-check.
- Dark, light and maximum-contrast themes; extra text sizes on top of the phone's own; Atkinson Hyperlegible font.

## Keys

| Key | Does |
| --- | --- |
| OK | Check off / put back |
| Hold OK, **#**, or ▶ | Item options |
| Any number or letter | Start adding (T9 works) |
| **\*** | Switch lists |
| Menu | App menu |
| Back | Clears the add box, then closes it |

## Build

```
./gradlew testDebugUnitTest   # 23 Robolectric tests; also writes F21-size screenshots to app/build/screenshots
./gradlew assembleRelease     # signed when keystore.properties (or the project signing key) is present
```

Maven Central is reached through Google's mirror (see `settings.gradle.kts`) because the direct host rate-limits CI.
