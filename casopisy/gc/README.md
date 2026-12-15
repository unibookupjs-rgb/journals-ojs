# Geographia Cassoviensis – téma

Web: https://journals.upjs.sk/index.php/gcass/ (SK, EN)

| Priečinok | Čo to je | Stav na serveri |
|---|---|---|
| `gcTheme/` | téma **GC** – plugin `plugins/themes/gcTheme` | **aktívna**, verzia 1.3.1 (15. 12. 2026) |
| `gcassTheme/` | pôvodná téma „Geographia Cassoviensis“ – `plugins/themes/gcassTheme` | nainštalovaná, vypnutá (záloha), 1.3.0 |
| `archiv/gc2/` | staršia téma „GC2 – Geographia Cassoviensis“ – `plugins/themes/gc2` | nainštalovaná, vypnutá; archív bez PHP, 1.0.0 |
| `styl-casopisu/gcass.css` | štýl časopisu (*Nastavenia › Webová stránka › Vzhľad › Štýl časopisu*) | nahratý, zhodný so serverom |
| `docs/GC-1.3.0-REKONSTRUKCIA.md` | ako sa zrekonštruovala verzia 1.3.0 a čo je overené | – |
| `overenie/` | test PHP pluginu, SHA-256 manifest verzie 1.3.0 | – |

Obe témy majú rovnaké šablóny, texty a správanie (gcTheme navyše zmeny 1.3.1).
Líšia sa priečinkom, triedou (`GcThemePlugin` / `GcassThemePlugin`) a názvom v zozname tém.

## Nastavenia témy (Vzhľad › Téma)

- Téma: **GC**
- Pozadie hlavičky: Mapa dodaná s témou
- Logo v hlavičke: Len logo
- Podtitul: SK „Vedecký časopis o geografii a príbuzných vedných disciplínach“, EN „Scientific journal of geography and related disciplines“

Návrat na pôvodnú tému: *Vzhľad › Téma* → „Geographia Cassoviensis“ → Uložiť (jej nastavenia ostali uložené).

## Nasadenie novej verzie

1. Upraviť `gcTheme/`, zvýšiť `<release>` vo `gcTheme/version.xml`.
2. Test: `php overenie/test_plugin.php gcTheme` (pre gcTheme s triedou GcThemePlugin upraviť `require`/`use` v teste).
3. Balík: `tar czf gcTheme-X.Y.Z.tar.gz gcTheme` (koreňový priečinok musí byť `gcTheme/`).
4. Portál: *Nastavenia › Webová stránka › Pluginy › Pluginy tém › GC › šípka › Aktualizovať* → nahrať balík → Uložiť.
5. Skontrolovať titulku, číslo, článok, vyhľadávanie a stránky O časopise v SK aj EN.

## História

**15. 12. 2026:** nepoužívané témy v časopisoch GC a SIC vypnuté (nie odinštalované): GC2, pôvodná gcassTheme, Bootstrap 3, Klasická, Rukopis, Health Sciences, Immersion, Material, Pragma. Zapnuté ostali len Predvolená téma a aktívna téma časopisu. GC2 zálohovaná do `archiv/gc2/`.

| Verzia | Dátum | Zmena |
|---|---|---|
| 1.3.1 | 2026-12-15 | Zapracované zmeny jadra OJS 3.5.0-6/7: bezpečnostná oprava `{translate\|escape key="submission.copyrightStatement" …}` v `article_details.tpl` (2 miesta), výslovný `router=ROUTE_PAGE` v odkazoch na článok (`article_summary.tpl`) a na PDF (`galley_link.tpl`). Vzhľad bez zmeny. |
| 1.3.0 | 2026-12-15 | Téma **GC** nainštalovaná vedľa pôvodnej a zapnutá; obsahovo zhodná s rekonštrukciou gcassTheme 1.3.0. |
| 1.3.0 | 2026-11-19 / 23 | Citácie z OpenAlex pod údajmi článku (nasadené na server v pôvodnej téme gcassTheme; zdrojový priečinok zrekonštruovaný 15. 12. 2026). |
| 1.2.x | 2026-11-20 – 23 | Menu s Domov a podmenu, sekčné menu v pravom stĺpci, SCImago, otvorený prístup + CC BY-NC-ND, logo Prírodovedeckej fakulty, stránka Príspevky. |
| 1.1.2 | 2026-11-20 | Posledná verzia so zachovaným pôvodným zdrojovým balíkom. |
