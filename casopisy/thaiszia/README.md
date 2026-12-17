# Thaiszia – Journal of Botany

Časopis Botanickej záhrady UPJŠ na portáli journals.upjs.sk (cesta `thaiszia`, ID kontextu 4).

| | |
|---|---|
| Téma | `thaisziaTheme/` – v OJS „Thaiszia“ (podradená téma k predvolenej téme OJS) |
| Verzia na serveri | **1.0.2** |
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
`frontend/pages/indexJournal.tpl` (zapísané v `kontrola/sablony.txt`). Ostatné stránky
(číslo, článok, archív, vyhľadávanie…) používajú šablóny predvolenej témy, len so štýlom Thaiszie.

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

- **1.0.2** (17. 12. 2026) – oprava: na titulke chýbal popis časopisu, údaje o čísle a štítok na hárku.
  `getLocalizedOption()` v OJS 3.5 padá, keď voľba témy ešte nebola uložená, a OJS výnimku v háčiku
  potichu zahodí. Stub v `overenie/` sa teraz správa ako OJS, takže test túto chybu zachytí.
  Pozn.: po aktualizácii môže server ešte asi minútu bežať so starým PHP (OPcache).

- **1.0.1** (17. 12. 2026) – oprava rozloženia horného pásika a riadku menu (prebíjali ich šírky
  z predvolenej témy), päta bez prázdneho stĺpca, rok v copyrighte, tlačidlá a hlásenia vo farbách Thaiszie.
- **1.0.0** (17. 12. 2026) – prvá verzia podľa návrhu v6, nainštalovaná a zapnutá v časopise Thaiszia.
