# Thaiszia – Journal of Botany

Časopis Botanickej záhrady UPJŠ na portáli journals.upjs.sk (cesta `thaiszia`, ID kontextu 4).

| | |
|---|---|
| Téma | `thaisziaTheme/` – v OJS „Thaiszia“ (podradená téma k predvolenej téme OJS) |
| Verzia na serveri | **2.9.4** |
| Stav časopisu | vypnutý (vidia ho len administrátori) |
| Návrh | `navrh/Thaiszia-OJS-hlavna-stranka-v6.jpg` (schválený 17. 12. 2026) |

## Čo téma robí

- biely horný pásik (ISSN, DOI prefix, jazyky, používateľské menu), tmavozelená hlavička s názvom
  a logom UPJŠ, oddelený zelený riadok menu s vyhľadávaním a tlačidlom na portál,
- na titulke: zameranie časopisu, „herbárový hárok“ s aktuálnym číslom, pás s údajmi,
  aktuálne číslo s číslovaným obsahom, oznamy, bočný panel a pás o Lajosovi Thaiszovi,
- päta so stĺpcami Časopis / Pre autorov / Kontakt,
- písma Crimson Text a Inter sú priamo v téme (`fonts/`, licencia OFL), nič sa nenačítava z Google.

Prepisuje šablóny jadra: `frontend/components/header.tpl`, `frontend/components/footer.tpl`,
`frontend/pages/indexJournal.tpl`, od 1.1.0 aj stránku článku (`pages/article.tpl`,
`objects/article_details.tpl`, `objects/galley_link.tpl`, citačný blok pluginu Citation Style Language)
a stránku čísla (`pages/issue.tpl`, `objects/issue_toc.tpl`) – všetko zapísané v `kontrola/sablony.txt`.
Článok, číslo a archív sú bez bočného panela (rozloženie ako v téme GC). Ostatné stránky
(O časopise, vyhľadávanie…) používajú šablóny predvolenej témy so štýlom Thaiszie a bočným panelom.

## Čo sa berie z nastavení časopisu

Prvky sa zobrazia až po vyplnení – kým údaj chýba, téma ho skryje:

- ISSN tlačené / online, DOI prefix → horný pásik a bočný panel,
- licencia (URL licencie, napr. CC BY 4.0) → štítok na titulke a blok Open access,
- popis časopisu, adresa a kontaktný e-mail → titulka a päta,
- logo časopisu (Webová stránka › Vzhľad) → v hlavičke vedľa loga UPJŠ.

Nastavenia témy (Webová stránka › Vzhľad › Téma): nadpis zamerania, rok prvého vydania (1991),
zoznam indexácií (BIOSIS, CAB Abstracts, Excerpta Botanica, Kew Record, Crossref).

## Nasadenie

1. Zvýšiť `<release>` vo `thaisziaTheme/version.xml`.
2. Overiť:
   ```
   php overenie/test_plugin.php thaisziaTheme
   php overenie/compile_templates.php <smarty-4/libs> thaisziaTheme
   ```
3. Zabaliť: `tar czf thaisziaTheme-X.Y.Z.tar.gz thaisziaTheme` (koreňový priečinok musí byť `thaisziaTheme/`).
4. Prvá inštalácia: *Pluginy › Nahrať nový plugin*. Ďalšie verzie: *Pluginy › Pluginy tém › šípka pri Thaiszia › Aktualizovať*.
5. Skontrolovať titulku, O časopise a vyhľadávanie v SK aj EN.

Pozor: OJS má vlastný modifikátor `date_format`, ktorý používa formát PHP `date()` (`Y`), nie `%Y`.

## História

- **2.9.4** (30. 12. 2026) – názov univerzity vždy celý („Pavol Jozef Šafárik University in Košice“) v anglickej adrese témy; na serveri opravená aj adresa časopisu (mailingAddress) a stránka Subscription.
- **2.9.3** (30. 12. 2026) – päta s veľkými kreslenými rastlinami ako v banneri (`images/footer-plants.jpg`), text ich prekrýva; jednotný hover: textové odkazy oranžové, tlačidlá zelené s bielym textom, Portál časopisov UPJŠ v zelenom menu biely so zeleným textom.
- **2.9.2** (30. 12. 2026) – tlačidlá s bielym textom pri prejdení myšou; „Odoslať príspevok“ v sekcii posudzovania vedie na odoslanie (submission); kompaktnejší blok „O časopise“; na stránke Pokyny pre autorov výrazné upozornenie „Zaslať nový príspevok…“ (kapitálky, farebný rámček).
- **2.9.1** (30. 12. 2026) – bez loga na konci riadku s menu; nižšia päta s menšími rastlinami.
- **2.9.0** (30. 12. 2026) – zadný herbárový lístok: okrúhle logo Botanickej záhrady (`logo-bz-round-sk.png` / `-en.png` podľa jazyka) namiesto kreslenej rastliny a štítku.
- **2.8.0–2.8.2** (30. 12. 2026) – podstránky s pravým stĺpcom (obálka aktuálneho čísla, jedno tlačidlo „Odoslať príspevok“, ISSN, indexácia, e-mail); redakčná rada v jednom stĺpci, ľudia ako karty; texty zarovnané do bloku s delením slov; na lístku v banneri jediné tlačidlo „Odoslať príspevok →“ (EN „Make a submission“); pod aktuálnym číslom na hlavnej stránke už len „Archív čísel“.
- **2.7.3** (30. 12. 2026) – kompaktnejší text na lístku.
- **2.7.2** (30. 12. 2026) – banner: riadok „Recenzovaný botanický časopis…“ nad logom, väčšie logo Thaiszie (100 px), pod ním podnadpis.
- **2.7.1** (30. 12. 2026) – herbárové lístky od seba, logo záhrady na zadnom lístku nie je prekryté; logá Thaiszie (`gc-logo.png`, `gc-logo-light.png`) prekreslené písmom Alegreya.
- **2.7.0** (30. 12. 2026) – nadpisy v písme Alegreya (vybrala redakcia), súbory v téme.
- **2.6.0** (30. 12. 2026) – nadpisy v písme Lora (súbory v téme, nič sa nenačítava z Google); banner na hlavnej stránke: logo Thaiszie, riadok „Recenzovaný botanický časopis…“ a podnadpis „Biosystematika, taxonómia, floristika, fytogeografia, fytocenológia a ekológia rastlín“ (voľba témy gcSubtitle), textový názov len pre čítačky; články opäť v jednom stĺpci, kompaktne.
- **2.5.0** (30. 12. 2026) – písmo Source Serif 4 (nadpisy) + Source Sans 3 (text) namiesto Crimson Text + Inter; nadpisy o tretinu menšie; len dve farby – zelená a svetlá hnedooranžová #e39b5f; menu bez kapitálok, nižší riadok, na konci biele logo Botanickej záhrady; podstránky: vyšší pás s logom Thaiszie; článok: bez ORCID, mená autorov oranžové bez zväčšenia; články v dvoch stĺpcoch, kompaktnejšie; odkaz PDF len „PDF“ s ikonou sťahovania.
- **2.4.1** (30. 12. 2026) – dva prekrývajúce sa herbárové lístky v banneri: predný „Odoslať rukopis · Podať článok →“ (bez „Pre autorov“), zadný s inou rastlinou a logom Botanickej záhrady UPJŠ ako herbárovým štítkom (`images/logo-bz.png`, biela verzia `logo-bz-light.png` v páse podstránok); menu zarovnané doľava, logo Thaiszie vpravo. Na serveri: položka Predplatné odstránená z menu (stránka ostáva v päte), predvolený jazyk časopisu angličtina.
- **2.3.0** (30. 12. 2026) – horná lišta biela, pás indexácie biely, riadok s logom a menu zelený (#2d4034) pod indexáciou (na podstránkach pod pásom), svetlá verzia loga `images/gc-logo-light.png`.
- **2.2.2** (30. 12. 2026) – podstránky: nadpis stránky už neprekrýva pás (menu je pod ním), nižší pás.
- **2.2.1** (30. 12. 2026) – tlačidlá vo svetlejšej hnedooranžovej (#e9ad78, `--thz-fill`) s tmavozeleným písmom; čiary a čísla ostávajú #c97d40.
- **2.2.0** (30. 12. 2026) – riadok s logom a menu presunutý pod banner; vyhľadávacie pole v hornej lište (namiesto lupy v menu); odkazy bez podčiarknutia, pri prejdení myšou sa mení len farba.
- **2.1.1** (30. 12. 2026) – téma prestavaná na šablóny a rozloženie témy GC (gcTheme 1.3.1): horná lišta s ISSN a jazykmi, biely riadok s logom a menu (Domov + položky + tlačidlo Portál časopisov UPJŠ), pás s názvom, podnadpisom a herbárovým hárkom „Odoslať rukopis“, pás indexácie, aktuálne číslo, O časopise s údajmi, posudzovanie v 5 krokoch, otvorený prístup, päta v štyroch stĺpcoch. Grafika Thaiszie: zelená + hnedooranžová (#c97d40), písmo Crimson Text + Inter, herbárový vzor v hlavičke, papraďová silueta v päte, logo T | THAISZIA. Štýl GC je súčasťou témy (`styles/gc-base.css`), farby a písmo v `styles/thaiszia.css`. Oprava: nikdy neuložená voľba témy (getLocalizedOption) už nezastaví priradenie premenných šablón. Skripty prestavby a test v `overenie/gc-test/`.
- **1.4.0** (30. 12. 2026) – herbárový hárok presunutý do hlavičky ako výzva „Pre autorov · Odoslať rukopis · Podať článok →“ (ako kruh v GC, len na hlavnej stránke); úvod hlavnej stránky bez hárku, jeden stĺpec.
- **1.3.1** (30. 12. 2026) – šesť položiek menu sa zmestí: kompaktnejšie menu, na obrazovkách užších ako 1400 px sa vyhľadávanie
  zbalí na ikonu lupy (po kliknutí sa pole rozbalí).
- **1.3.0** (30. 12. 2026) – svetlejšia hlavička (#3b5345) a herbárový hárok (biely, svetlejšia kresba), v päte odkaz na stránku
  Predplatné a výmena (`subscription`). Menu časopisu je nastavené v OJS podľa pôvodného webu: Zameranie · Redakčná rada ·
  Obsah čísel · Pokyny pre autorov · Predplatné · Lajos Thaisz.
- **1.2.1** (30. 12. 2026) – obsah zarovnaný s hlavičkou (rovnaký okraj), malé nadpisy rubrík v zozname článkov na titulke.
- **1.2.0** (30. 12. 2026) – kompaktnejší vzhľad podľa GC: nižšia hlavička (názov 62 px namiesto 96 px), menšie nadpisy
  (stránka 32 px, sekcie 24 px, podnadpisy 19 px, názov článku 30 px), menšie medzery medzi odsekmi a sekciami,
  užšia titulka (zameranie, hárok, pás s údajmi), obsah široký 1184 px ako pri GC.
- **1.1.3** (30. 12. 2026) – päta: Redakčná rada vedie na vlastnú stránku `editorial-board`, pribudol odkaz na stránku
  `lajos-thaisz`; pás o Lajosovi Thaiszovi s opraveným textom podľa článku V. Mikoláša (Thaiszia 1, 1991) a odkazom
  „Viac o Lajosovi Thaiszovi“; predvolená indexácia podľa obálky 2026 (Web of Science/BIOSIS, Scopus, CAB International,
  Excerpta Botanica, Kew Record).
- **1.1.2** (30. 12. 2026) – stránka čísla bez posunu a čiary predvolenej témy okolo rubrík.
- **1.1.1** (30. 12. 2026) – menšie nadpisy blokov (Citácie, Údaje o čísle, rubriky v obsahu čísla),
  PDF tlačidlo už neprekrýva dlhé názvy článkov, pätkový nadpis v kartách archívu.
  Pozn.: OJS pridáva k CSS len verziu OJS (`?v=3.5.0.7`), preto môže prehliadač chvíľu zobrazovať starý štýl
  (pomôže Ctrl+F5).
- **1.1.0** (30. 12. 2026) – podstránky usporiadané ako v GC:
  stránka článku bez bočného panela (nadpis, autori s afiliáciami, riadok s údajmi publikované / strany /
  jazyk / DOI, citácie z OpenAlex; vľavo abstrakt, kľúčové slová a referencie, vpravo tlačidlá PDF a Citovať,
  citácia, bibliografické údaje a licencia), stránka čísla (číslovaný obsah vľavo, obálka a údaje o čísle
  vpravo) a archív ako mriežka čísel na celú šírku. Predtým mal článok tri úzke stĺpce
  (dva stĺpce predvolenej šablóny článku + bočný panel).

- **1.0.2** (17. 12. 2026) – oprava: na titulke chýbal popis časopisu, údaje o čísle a štítok na hárku.
  `getLocalizedOption()` v OJS 3.5 padá, keď voľba témy ešte nebola uložená, a OJS výnimku v háčiku
  potichu zahodí. Stub v `overenie/` sa teraz správa ako OJS, takže test túto chybu zachytí.
  Pozn.: po aktualizácii môže server ešte asi minútu bežať so starým PHP (OPcache).

- **1.0.1** (17. 12. 2026) – oprava rozloženia horného pásika a riadku menu (prebíjali ich šírky
  z predvolenej témy), päta bez prázdneho stĺpca, rok v copyrighte, tlačidlá a hlásenia vo farbách Thaiszie.
- **1.0.0** (17. 12. 2026) – prvá verzia podľa návrhu v6, nainštalovaná a zapnutá v časopise Thaiszia.
