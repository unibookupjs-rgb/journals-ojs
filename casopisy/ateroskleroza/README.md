# Ateroskleróza

Časopis Lekárskej fakulty UPJŠ na portáli journals.upjs.sk (cesta `ateroskleroza`, ID kontextu 8).
Pôvodný web: https://www.upjs.sk/lekarska-fakulta/fakulta/casopisy-vydavane-lf/ateroskleroza/

| | |
|---|---|
| Téma | `atsJournalTheme/` – v OJS „Ateroskleróza“ (podradená téma k predvolenej téme OJS) |
| Verzia na serveri | **1.0.2** |
| Návrh | `navrh/` – variant 4 (slivková, šampanská, motív cievneho stromu), schválený 15. 12. 2026 |
| Stav časopisu | nastavený, zatiaľ **vypnutý** (neverejný) |

## Priečinky

- `atsJournalTheme/` – téma. Rozloženie a pomocné funkcie z témy SIC 1.0.2 (tá vychádza z Thaiszie a GC); vlastná hlavička
  (horný pás, biely pás s logom, menu), slivkový banner s údajmi o časopise na titulke, databázy, titulka a päta.
  Štýl: `styles/gc-base.css` (rozloženie), `styles/ats-X.Y.Z.css` (grafika; názov súboru meniť s verziou).
  Písma Lora (nadpisy) a Source Sans 3 (text) sú súčasťou témy. Logo a kresba stromu: `images/logo.svg`, `images/strom.svg`.
- `obsah/obsah.py` → `obsah.json` – texty z pôvodného webu (SK, anglický preklad): popis a O časopise, pokyny pre autorov
  a vlastné stránky menu `redakcna-rada`, `recenzne-konanie`, `zasielanie-prispevku`, `kontakty`.
- `import/` – import čísla 30 (2026) 3–4 (Native XML, 10 článkov). PDF sú odkazy na pôvodný web. `ats-obalka.jpg` je
  univerzálna obálka (náhľad časopisu aj obálka čísla), zdroj `obalka.html`.

## Čo treba vedieť

- Menu je v OJS (Webová stránka › Nastavenie › Navigácia): Aktuálne číslo, Archív, O časopise, Redakčná rada, Pokyny pre autorov,
  Recenzné konanie, Zasielanie príspevku, Kontakty, Portál. Podstránky sú vlastné stránky menu (typ „Vlastná stránka“), nie plugin
  Statické stránky – ten v časopise nie je zapnutý (jeho stránky nedostávajú údaje témy).
- Položky z `AUTHOR_PAGES` v PHP triede témy idú v ľavom menu a v päte do skupiny „Pre autorov“.
- Články sa nečíslujú, na stránke čísla sú rozdelené podľa rubrík (Úvodník, Pôvodné články, Kazuistiky, Aktuality).
  Na titulke sú prvé 4 články (`HOME_ARTICLES`).
- Databázy, údaje v banneri a tabuľka „Základné údaje“ sú v téme (`INDEXING`, `locale/`).
- Číslo 30 (2026) 3–4: autori sú zatiaľ tak ako na pôvodnom webe (priezvisko a iniciála, bez pracovísk a e-mailov); abstrakty, kľúčové slová a strany chýbajú.
- Číslo 30 (2026) 1–2 (2. 1. 2027): všetkých 8 článkov zo Zenoda (komunita UPJŠ, DOI 10.33542/ATE2026-12-1 až -8),
  rubriky Pôvodné články a Prehľadové články (rubrika PR založená 2. 1. 2027). Mená, ORCID a DOI zo Zenoda, pracoviská, abstrakty, kľúčové slová a literatúra
  z PDF (pdf.js v prehliadači, import Native XML). Všetkých 8 PDF je v OJS: 12-1, 12-4, 12-6 vložené v XML,
  ostatných 5 nahraných 2. 1. 2027 po zvýšení limitu servera (API submissions/{id}/files, fileStage 10, assocType 521 = galéria,
  potom v galérii zrušený odkaz urlRemote). Dátum publikovania podľa Zenoda (10. 6., resp. 15. 6. 2026).
  Anglické názvy pracovísk sú preklad.

## Nasadenie

1. Zvýšiť `<release>` vo `atsJournalTheme/version.xml` a premenovať `styles/ats-X.Y.Z.css` (aj v PHP triede).
2. `tar czf atsJournalTheme-X.Y.Z.tar.gz atsJournalTheme` (menej ako 1 MB – limit servera).
3. *Pluginy › Pluginy tém › šípka pri Ateroskleróza › Aktualizovať*.
4. Skontrolovať titulku, číslo, článok, podstránky a vyhľadávanie v SK aj EN.

## História

- **1.0.2** (2. 1. 2027) – tabuľka údajov na stránke O časopise (popisy sa prekrývali).
- **1.0.1** (2. 1. 2027) – tabuľka „Základné údaje“ na titulke, odkaz na archív na pôvodnom webe, väčšie nadpisy rubrík.
- **1.0.0** (2. 1. 2027) – prvá verzia podľa schváleného návrhu (variant 4), nainštalovaná a zapnutá v časopise.
