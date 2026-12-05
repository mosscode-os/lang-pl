# Mosscode-Sprachpaket Polnisch (Polski)

[English](README.md) · **Deutsch**

> [!WARNING]
> **Noch nie auf echter Hardware getestet.** Mosscode lief bisher nur im Simulator auf dem PC und in Host-Tests. Die Treiber für das M5Stack PaperMono (E-Paper, Touch, LoRa, NFC, Energie) liefen noch auf keinem echten Gerät; die Inbetriebnahme beginnt Mitte Dezember 2026. Flashen kann fehlschlagen oder das Gerät in einen Zustand bringen, der eine Wiederherstellung braucht. Nutzung auf eigene Gefahr.

Übersetzt die Oberfläche von [Mosscode](https://github.com/mosscode-os/mosscode) ins Polnische: Startbildschirm, Statusleiste, Datum, Mitteilungen, die eingebauten Apps (Einstellungen, Uhr, Hallo, Notizen, Store, MeshCore) und die Store-Apps Zähler, Leser, Funkbuch und 40C3_Namebadge. Braucht Mosscode ab Gate-ABI 0.14 (OS 0.27.0).

Nach der Installation aus dem Store steht „Polski“ in den Einstellungen unter „Sprache“. Texte, die das Paket nicht kennt, erscheinen auf Englisch. Ist die Tastatur „Polski (QWERTY)“ (Paket `kbd-pl`) installiert, schaltet das OS sie beim Wechsel auf diese Sprache an.

|  |  |  |  |
| --- | --- | --- | --- |
| <img src="docs/images/home-pl.png" width="200" alt="Startbildschirm"> | <img src="docs/images/settings-pl.png" width="200" alt="Einstellungen"> | <img src="docs/images/store-pl.png" width="200" alt="Store"> | <img src="docs/images/meshcore-pl.png" width="200" alt="MeshCore"> |
| Startbildschirm | Einstellungen | Store | MeshCore |

Screenshots aus dem Simulator, Oberfläche auf Polnisch.

Die Übersetzungen sollen noch von Muttersprachlern gegengelesen werden. Korrekturen sind als Pull Request willkommen.

## Inhalt

| Datei | Inhalt |
| --- | --- |
| `app.json` | Paket der Art `lang`, Sprache `pl` |
| `assets/strings.txt` | alle Texte, je Besitzer ein Abschnitt (`[os.shell]`, `[org.mosscode.counter]`, …) |
| `assets/font-*.bin` | Zusatzschriften (IBM Plex, LVGL-Binärformat) für ą, ć, ę, ł, ń, ś, ź, ż (auch groß) |

## Bauen

```sh
./build.sh            # build/org.mosscode.lang-pl-<version>.spore
./build.sh --fonts    # vorher die Schriften neu erzeugen
```

Braucht das SDK und das `spore`-Werkzeug des OS wie die Apps; `--fonts` braucht das OS-Repo daneben und `npx` für `lv_font_conv`. Prüfen, ob alle Texte da sind und die Platzhalter stimmen: `mosscode/tools/lang/check_pack.py assets/strings.txt --app org.mosscode.counter=…` (siehe dort).

## Lizenz

MIT, siehe `LICENSE`. Die Schriften stammen aus IBM Plex (SIL Open Font License 1.1, Text in `assets/LICENSE-IBMPlex.txt`).
