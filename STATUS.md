# STATUS – Sprachpaket Polnisch (`org.mosscode.lang-pl`)

## Aktueller Stand
- Version 1.10.0 (für Mosscode 0.38.0): Texte für „WLAN und Updates“ (WLAN, Netze, System-Update) und „Katalog aus dem Netz laden“ (1064 Texte).
- Version 1.9.0 (für Mosscode 0.37.0): Texte für „Datum und Uhrzeit“, „Scharfe Schrift (Test)“ und „Version X wiederherstellen“ (1012 Texte). Polnisch: echte Mehrzahlformen (`.few`, `.many`) für Sprünge, Kontakte, Knoten, Katalog und neue Mitteilungen; deshalb `os_min` "0.22".
- Version 1.8.0: Texte für Mosscode 0.36.0 (MeshCore: Bereich je Kanal, Nachbarn, Zugriffsliste, Regionen, Längenhinweis; Meshtastic: Längenhinweis; Store: Suche, Kategorien, Rollback), maschinell übersetzt.
- Version 1.7.0: Wecker-Texte (Mosscode 0.34.0: Tage, einmalig, Bearbeiten in der Uhr-App, Schlummern), maschinell übersetzt.
- Version 1.6.0: NFC-Texte (Mosscode 0.33.0: App „NFC“, Gerätetest-NFC-Prüfung, Store-Recht), maschinell übersetzt.
- Version 1.5.0: Meshtastic-Texte (Mosscode 0.32.0: App, Dienst, Store, Funk-Einstellung), maschinell übersetzt. Davor Version 1.4.0 (für Mosscode 0.27.0 bis 0.31.0, Gate-ABI 0.14): alle 656 Texte (mit dem Leser aus OS 0.31.0, der Refresh-Art und dem Schlierentest aus OS 0.30.0, dem Gerätetest aus OS 0.29.0) von OS, eingebauten Apps und Store-Apps (Stand 30.11.2026, mit der Tastatur-Auswahl aus OS 0.28.0); schlägt das Tastaturlayout `pl` vor (Paket `kbd-pl`), das beim Wechsel auf die Sprache angeschaltet wird, wenn es installiert ist; Zusatzschriften für ą, ć, ę, ł, ń, ś, ź, ż (auch groß).

## Offene Aufgaben
- Von Muttersprachlern gegenlesen lassen (Übersetzung maschinell erstellt).
- Auf dem echten Panel prüfen, ob die Texte in Knöpfe und Karten passen.
- Neue Texte nachziehen, wenn OS oder Apps welche bekommen (`check_pack.py` zeigt fehlende).

## Entscheidungen
- Die Namen der Teile im Namensschild (Kopf, Augen, …) bleiben ohne Sonderzeichen: Das Schild zeichnet sie mit seiner eigenen Schrift, die nur ASCII und deutsche Umlaute hat.

## Bekannte Probleme
- Mehrzahl kennt das OS nur als „eins“ und „mehrere“.
