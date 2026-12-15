# GC2 – Geographia Cassoviensis (archív)

Záloha staršej témy **GC2** (`plugins/themes/gc2`) zo servera journals.upjs.sk.

| | |
|---|---|
| Verzia | 1.0.0.0 (`version.xml`, dátum 2026-11-19) |
| Trieda | `Gc2ThemePlugin` |
| Stav na serveri | nainštalovaná, **vypnutá** (15. 12. 2026), žiadny časopis ju nepoužíva |
| Nahradila ju | téma GC (`casopisy/gc/gcTheme`) |

## Čo obsahuje

- `templates/frontend/components/header.tpl`, `footer.tpl` – upravená hlavička a päta OJS 3.5.0 (horná lišta, jazyky, mapový pás, kruh aktuálneho čísla, logá v päte)
- `styles/gc2.css`, `styles/fonts.css` – štýly a písmo Barlow / Barlow Condensed
- `images/` – mapa, logo GC, logá UPJŠ, PriF a UK, silueta
- `fonts/` – písma Barlow (SIL OFL)
- `version.xml`

## Čo chýba

Súbory PHP (`index.php`, `Gc2ThemePlugin.php`) server nevydá (vykoná ich), takže v zálohe **nie sú**.
Záloha preto nie je inštalovateľný balík – slúži ako archív dizajnu a šablón.

## Overenie

Všetkých 26 súborov je bajtovo zhodných so serverom (SHA-256 porovnané 15. 12. 2026), pozri `SHA256SUMS.txt`.
