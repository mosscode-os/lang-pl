# Mosscode language pack Polish (Polski)

**English** · [Deutsch](README.de.md)

> [!WARNING]
> **Never tested on real hardware.** Mosscode has so far only run in the desktop simulator and in host tests. The drivers for the M5Stack PaperMono (e-paper, touch, LoRa, NFC, power) have not run on a real device yet; hardware bring-up starts in mid-December 2026. Flashing may fail or leave the device in a state that needs recovery. Use at your own risk.

Translates the interface of [Mosscode](https://github.com/mosscode-os/mosscode) into Polish: home screen, status bar, date, notifications, the built-in apps (Settings, Clock, Hello, Notes, Store, MeshCore) and the store apps Counter, Reader, Funkbuch and 40C3_Namebadge. Needs Mosscode from Gate ABI 0.14 (OS 0.27.0).

After installing from the store, "Polski" appears in the settings under "Language". Texts the pack does not know appear in English. If the keyboard "Polski (QWERTY)" (package `kbd-pl`) is installed, the OS switches it on when you change to this language.

|  |  |  |  |
| --- | --- | --- | --- |
| <img src="docs/images/home-pl.png" width="200" alt="Home screen"> | <img src="docs/images/settings-pl.png" width="200" alt="Settings"> | <img src="docs/images/store-pl.png" width="200" alt="Store"> | <img src="docs/images/meshcore-pl.png" width="200" alt="MeshCore"> |
| Home screen | Settings | Store | MeshCore |

Screenshots from the simulator, Polish UI.

The translations still need to be proofread by native speakers. Corrections are welcome as pull requests.

## Contents

| File | Contents |
| --- | --- |
| `app.json` | package of kind `lang`, language `pl` |
| `assets/strings.txt` | all texts, one section per owner (`[os.shell]`, `[org.mosscode.counter]`, …) |
| `assets/font-*.bin` | extra fonts (IBM Plex, LVGL binary format) for ą, ć, ę, ł, ń, ś, ź, ż (also upper case) |

## Building

```sh
./build.sh            # build/org.mosscode.lang-pl-<version>.spore
./build.sh --fonts    # regenerate the fonts first
```

Needs the SDK and the OS `spore` tool, like the apps; `--fonts` needs the OS repo next to it and `npx` for `lv_font_conv`. To check that all texts are present and the placeholders match: `mosscode/tools/lang/check_pack.py assets/strings.txt --app org.mosscode.counter=…` (see there).

## License

MIT, see `LICENSE`. The fonts come from IBM Plex (SIL Open Font License 1.1, text in `assets/LICENSE-IBMPlex.txt`).
