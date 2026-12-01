# STATUS – Sprachpaket Polnisch (`org.mosscode.lang-pl`)

## Aktueller Stand
- Version 1.1.0 (für Mosscode 0.27.0/0.28.0, Gate-ABI 0.14): alle 584 Texte von OS, eingebauten Apps und Store-Apps (Stand 30.11.2026, mit der Tastatur-Auswahl aus OS 0.28.0); schlägt das Tastaturlayout `pl` vor (Paket `kbd-pl`), das beim Wechsel auf die Sprache angeschaltet wird, wenn es installiert ist; Zusatzschriften für ą, ć, ę, ł, ń, ś, ź, ż (auch groß).

## Offene Aufgaben
- Von Muttersprachlern gegenlesen lassen (Übersetzung maschinell erstellt).
- Auf dem echten Panel prüfen, ob die Texte in Knöpfe und Karten passen.
- Neue Texte nachziehen, wenn OS oder Apps welche bekommen (`check_pack.py` zeigt fehlende).

## Entscheidungen
- Die Namen der Teile im Namensschild (Kopf, Augen, …) bleiben ohne Sonderzeichen: Das Schild zeichnet sie mit seiner eigenen Schrift, die nur ASCII und deutsche Umlaute hat.

## Bekannte Probleme
- Mehrzahl kennt das OS nur als „eins“ und „mehrere“.
