# Geographia Cassoviensis – rekonštrukcia témy gcassTheme 1.3.0

Dátum: 15. 12. 2026
Zdroj na porovnanie: živý web https://journals.upjs.sk/index.php/gcass/ (SK aj EN), plugin `plugins/themes/gcassTheme`, `version.xml` = 1.3.0.0 (2026-11-19), súbory na serveri zmenené 23. 11. 2026.
Základ: balík `GC_vzhlad_OJS_2026-11-20-v112.zip` (gcassTheme 1.1.2), rovnaký ako historická verzia v repozitári `unibookupjs-rgb/journals-ojs`.

**Toto je rekonštrukcia, nie kópia serverového priečinka.** Hlavný súbor `GcassThemePlugin.php` (a `index.php`) server verejne nevydáva (HTTP 500), takže ich nebolo možné prečítať ani porovnať.

## Výsledok porovnania so serverom (SHA-256, súbor po súbore)

| Skupina | Počet | Stav |
|---|---|---|
| Šablóny `.tpl` (22 vrátane `gcPrimaryMenu.tpl`, `gcSectionNav.tpl`, `pages/submissions.tpl`) | 22 | **bajtovo zhodné** so serverom |
| Jazykové súbory `locale/sk`, `locale/en` | 2 | **bajtovo zhodné** |
| `version.xml`, `js/gcass.js`, `styles/fonts.css` | 3 | **bajtovo zhodné** |
| Písma (16 × woff2 + licencia), obrázky `gc-logo.png`, `header-map.jpg`, `logo-upjs-sk/en.png`, `silhouette.png` | 22 | **bajtovo zhodné** |
| Štýl časopisu `css/gcass.css` (na serveri `public/journals/2/styleSheet.css`) | 1 | **bajtovo zhodný** (136 457 B) |
| `images/logo-prif-sk.png`, `images/logo-prif-en.png` (nové v 1.2.0) | 2 | **obrazovo zhodné, nie bajtovo** – rekonštruované z vykreslenia v prehliadači (rozmery 415 × 87 a 476 × 100 px a priehľadnosť sedia, súčet hodnôt pixelov sa líši o < 0,15 %) |
| `GcassThemePlugin.php` | 1 | **rekonštruovaný**, server ho nevydáva |
| `index.php` | 1 | prevzatý z 1.1.2, na serveri existuje, ale nedá sa prečítať |

Kontrolný súbor so SHA-256 všetkých súborov balíka: `overenie/manifest-1.3.0-rekonstrukcia.txt`.

## Čo sa zmenilo medzi 1.1.2 a 1.3.0 (zistené z verejných súborov)

Úplné rozdiely: `overenie/zmeny-1.1.2-na-1.3.0-tema.diff` a `overenie/zmeny-1.1.2-na-1.3.0-gcass-css.diff`.

- **1.2.0 – menu:** nové `components/gcPrimaryMenu.tpl` (odkaz Domov na začiatku, rodičovské položky s podmenu, za „Príspevky“ odkaz „Podať príspevok“); hlavička ho načítava cez `load_menu … path="frontend/components/gcPrimaryMenu.tpl"`.
- **1.2.0 – sekčné menu v pravom stĺpci:** nové `components/gcSectionNav.tpl`; päta ho vkladá na začiatok bočného panela. Blok „Informácie“ je skrytý v CSS.
- **1.2.0 – titulka:** widget SCImago (ID 21100815425), sekcia Otvorený prístup + CC BY-NC-ND 4.0 (BY/NC/ND), údaj „Vychádza na: Prírodovedecká fakulta…“ ako prvý riadok údajov o časopise, „Doplnkový obsah“ sa nezobrazuje.
- **1.2.0 – päta:** logá UPJŠ a Prírodovedeckej fakulty (SK/EN), stĺpce Časopis / Pre autorov / Kontakt, adresa redakcie v jazyku stránky.
- **1.2.0 – detail článku:** licencia článku alebo predvolená licencia časopisu s odznakom Open Access a CC.
- **1.2.2 – stránka Príspevky:** vlastná kópia `pages/submissions.tpl` („Autorské práva a licencia“, riadok s licenciou CC, krátka poznámka o ochrane osobných údajov s odkazom).
- **1.2.3 – 1.2.8:** pokusy s citáciami (Dimensions, Crossref) – zostali už len v CSS, šablóny ich nepoužívajú.
- **1.3.0 – citácie z OpenAlex:** riadok „Citácie“ pod údajmi článku, počet načítaný v prehliadači z api.openalex.org podľa DOI, rozbaľovací zoznam citujúcich prác.
- Jazykové texty: 3 upravené (podtitul hero, text O časopise, text päty – doplnená Prírodovedecká fakulta) a 31 nových kľúčov v SK aj EN.

## Ako bol zrekonštruovaný GcassThemePlugin.php

Vychádza z 1.1.2 a dopĺňa len to, čo šablóny 1.3.0 potrebujú a čo je vidieť na živom webe:

| Premenná / zmena | Odkiaľ je odvodená |
|---|---|
| `gcUrlBase` (napr. `https://journals.upjs.sk/index.php/gcass/sk/`), `gcNavKey` (`about`, `about/contact`, `eticke-zasady` …) | logika `gcSectionNav.tpl` + overenie, na ktorých stránkach je sekčné menu a ktorá položka je aktívna (12 stránok SK, 3 EN) |
| `gcLang` | odkaz na licenciu CC (`deed.sk` / `deed.en`) na titulke |
| `gcMailingAddress` a adresa v údajoch o časopise z jazykového súboru | na EN stránke je adresa po anglicky, hoci nastavenie OJS nie je viacjazyčné |
| `gcScimagoId` = 21100815425 (konštanta) | widget na titulke; v nastaveniach témy (API `contexts/2/theme`) nová voľba nie je |
| údaj „Vychádza na“ ako prvý | poradie riadkov v údajoch o časopise na titulke |

Nastavenia témy na serveri (čítané len na overenie): `gcHeaderBackground = map`, `gcLogoMode = logo`, `gcSubtitle` SK/EN vyplnený – rovnaké tri voľby ako v 1.1.2.

**Nedá sa potvrdiť bez serverového priečinka:** či skutočný PHP obsahuje aj ďalší kód (napr. zvyšky Crossref/Dimensions z 1.2.3–1.2.7, iné názvy pomocných funkcií, iný spôsob výpočtu `gcUrlBase`). Na vzhľad a správanie stránok, ktoré boli overené, to vplyv nemá.

## Prieskum živého webu (15. 12. 2026, SK aj EN)

Prehliadač bol prihlásený pod účtom správcu, takže odhlásené zobrazenia (prihlasovací formulár, registrácia, obnova hesla) sa nedali pozrieť bez odhlásenia – `login` a `login/lostPassword` presmerujú na nástenku, `user/register` hlási „Registrácia dokončená“.

| Stránka (SK / EN) | Stav | Rozloženie a prvky |
|---|---|---|
| `/` titulka | 200 | horný pruh (ISSN, e-mail, SK/EN, používateľ), logo GC, menu, lupa; hero s mapou a kruhom „Odoslať rukopis“; pás indexácie (JIF Q3·JCI Q3, Scopus, WoS·ESCI, ERIH PLUS); aktuálne číslo s obálkou a číslovanými článkami; O časopise + údaje + SCImago; 5 krokov recenzie; Otvorený prístup + CC; päta 4 stĺpce; bez bočného panela |
| `about`, `about/contact`, `about/privacy`, `eticke-zasady`, `otvoreny-pristup` | 200 | úzky mapový pás, drobčeky, pravý stĺpec: sekčné menu „O časopise“ (6 položiek, aktívna zvýraznená) + Odoslať príspevok + Informácie (skryté) |
| `instructions`, `recenzne-konanie`, `about/submissions` | 200 | ako vyššie, sekčné menu „Pre autorov“ (3 + „Podať príspevok →“) |
| `redakcna-rada` | 200 | bez bočného panela (FULL_WIDTH_PAGES) |
| `issue/current` → `issue/view/1`, `issue/view/{id}` | 200 | bez bočného panela, obálka, obsah čísla; nadpis „Ročník XX · Číslo 1“ |
| `issue/archive` | 200 | „Najnovšie čísla“ (obálky) + „Staršie ročníky“; 38 čísel |
| `article/view/{id}` | 200 | hlavička článku, autori (odkazy na vyhľadávanie), riadok údajov, riadok Citácie (OpenAlex), tlačidlo Stiahnuť PDF (s jazykom), Citovať, abstrakt, kľúčové slová (odkazy), referencie; vpravo menu stránky, citácia, bibliografické údaje, licencia; mriežka 820 px + 300 px |
| `article/view/{id}/{galley}` | 200 | prehliadač PDF jadra OJS (téma ho nemení) |
| `search/search`, `?query=`, `?keyword=`, bez výsledkov | 200 | formulár, výsledky, pravý stĺpec; `?keyword=` dáva nadpis „Články s kľúčovým slovom …“ |
| `submission` | 200 | sprievodca podaním (aplikácia jadra) |
| neexistujúca stránka / článok | 404 | stránka chyby jadra OJS |
| neexistujúce číslo | 200 → `user/authorizationDenied` | stránka jadra v téme |

Interakcie (overené v prehliadači):
- **Mobil (390 px):** menu skryté, tlačidlo „Menu“ ho otvorí (`aria-expanded="true"`), Esc ho zavrie. Do 991 px je menu skryté za tlačidlom, od 992 px je vodorovné.
- **Titulka podľa šírky:** 1024 px – O časopise a Otvorený prístup v dvoch stĺpcoch, päta 4 stĺpce; 768 px – jeden stĺpec, licencie BY/NC/ND tri vedľa seba, päta 2 stĺpce; 390 px – všetko v jednom stĺpci.
- **Citácie OpenAlex:** napr. článok 34 (DOI 10.33542/GC2023-1-01) ukáže „2“, po kliknutí sa rozbalí zoznam 2 citujúcich prác a tlačidlo „Skryť citujúce práce ▴“; článok bez citácií ukáže „0“; starší článok, ktorý OpenAlex nepozná, ukáže „–“.

Pozorované nedostatky živej verzie (rekonštrukcia ich verne preberá, neopravuje):
- Rodičovské položky menu „O časopise“ a „Pre autorov“ majú odkaz `#` – podmenu sa otvára pri prejdení myšou, klik na rodiča nikam nevedie (komentár v šablóne sľubuje otvorenie prvej podstránky).
- Sivý pás „O časopise“ na titulke (`.gc-band-full`, 100vw) je pri klasickom posuvníku o šírku posuvníka širší ako okno (vodorovné posunutie ~10–20 px).
- V `article_details.tpl` chýba bezpečnostná oprava z OJS 3.5.0-6/7 (`{translate|escape key="submission.copyrightStatement"…}`); rovnako ako na serveri. Odporúčam ju doplniť v ďalšej verzii.

## Lokálne testy

- `php -l GcassThemePlugin.php` – bez chýb.
- `overenie/test_plugin.php` (PHP so zástupnými triedami OJS): 64 kontrol – sekčné menu a bočný panel na 13 typoch stránok v SK aj EN zodpovedajú živému webu; `gcUrlBase`, `gcLang`, `gcScimagoId`, poradie údajov o časopise, adresa v jazyku stránky; všetky kľúče prekladov použité v šablónach existujú v SK aj EN; všetky obrázky, na ktoré šablóny odkazujú, sú v balíku. Výsledok: všetky prešli.
- Spustenie: `php overenie/test_plugin.php gcassTheme`.
- **Neotestované:** inštalácia do skutočného OJS 3.5 (nemám testovaciu inštanciu) a vykreslenie stránok s rekonštruovaným PHP v OJS. Šablóny sú však bajtovo totožné s tými, ktoré na serveri bežia.
