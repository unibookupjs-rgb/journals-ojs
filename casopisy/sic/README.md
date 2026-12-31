# STUDIA IURIDICA Cassoviensia (SIC)

Časopis Právnickej fakulty UPJŠ na portáli journals.upjs.sk (cesta `sic`, ID kontextu 3). Pôvodný web: https://sic.pravo.upjs.sk

| | |
|---|---|
| Téma | `sicJournalTheme/` – v OJS „SIC“ (podradená téma k predvolenej téme OJS) |
| Verzia na serveri | **1.0.2** |
| Záloha | pôvodná téma `sicTheme` („Studia Iuridica Cassoviensia“, november 2026) ostáva na serveri nainštalovaná |
| Návrh | `navrh/` (schválený 31. 12. 2026) |

## Priečinky

- `sicJournalTheme/` – téma. Rozloženie a pomocné funkcie z témy Thaiszia 2.9.4 (tá vychádza z GC); vlastná hlavička, titulka,
  stránka čísla, archív, ľavé menu podstránok a päta. Štýl: `styles/gc-base.css` (rozloženie), `styles/sic-X.Y.Z.css` (grafika SIC; názov súboru meniť s verziou, aby prehliadače nezobrazovali starý štýl).
- `obsah/obsah.py` → `obsah.json` – texty z webu SIC (SK, EN), ktoré sú v nastaveniach OJS a na vlastných stránkach
  `redakcia`, `redakcna-rada`, `licencne-podmienky`, `zasielanie-prispevku`.
- `import/` – import Special issue 2026 (Native XML). PDF sú odkazy na pôvodný web, kým sa nenahrajú do OJS.

## Čo treba vedieť

- Menu je v OJS (Webová stránka › Nastavenie › Navigácia). Položky z `AUTHOR_PAGES` v PHP triede témy idú v ľavom menu a v päte
  do skupiny „Pre autorov“, ostatné do skupiny „Časopis“.
- Články sa číslujú „Čl. 1, Čl. 2…“. Sekcia so skrytými autormi (Editoriál) sa nečísluje a nie je na titulke.
- Názov čísla: ak má číslo zapnutý názov (Special issue), zobrazí sa ten, inak „Číslo N“.
- Podmienky publikácie = Pokyny pre autorov (Pracovný postup › Podanie). Nadpisy 2. úrovne sa na webe zbaľujú.
- Databázy pod hlavičkou, adresa redakcie, termíny a texty titulky sú v téme (`INDEXING`, `locale/`).

## Nasadenie

1. Zvýšiť `<release>` vo `sicJournalTheme/version.xml`.
2. `tar czf sicJournalTheme-X.Y.Z.tar.gz sicJournalTheme` (menej ako 1 MB – limit servera).
3. *Pluginy › Pluginy tém › šípka pri SIC › Aktualizovať*.
4. Skontrolovať titulku, číslo, článok a vyhľadávanie v SK aj EN.

## História

- **1.0.2** (31. 12. 2026) – odkazy sa pri prejdení myšou nepodčiarkujú, mení sa len farba.
- **1.0.1** (31. 12. 2026) – nižšia hlavička: názov v jednom riadku, menšia karta na zaslanie príspevku, databázy v jednom úzkom riadku, nižšie menu a pás podstránok; v pozadí hlavičky fotografia z webu sic.pravo.upjs.sk namiesto kresby budovy, päta bez kresby.
- **1.0.0** (31. 12. 2026) – prvá verzia podľa schváleného návrhu.
