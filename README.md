# Témy OJS – journals.upjs.sk

Vlastné témy pre Portál vedeckých časopisov UPJŠ (OJS 3.5).
Vydavateľstvo ŠafárikPress Univerzitnej knižnice UPJŠ.

## Štruktúra

```
portal/                     hlavná stránka portálu (celý web journals.upjs.sk)
  upjsPortalTheme/          téma portálu
casopisy/                   jeden priečinok na každý časopis s vlastnou témou
  gc/                       Geographia Cassoviensis
    gcTheme/                AKTÍVNA téma „GC“
    gcassTheme/             pôvodná téma (na serveri ostáva ako záloha)
    styl-casopisu/gcass.css štýl časopisu (Vzhľad › Štýl časopisu)
    docs/                   správy a postupy
    overenie/               testy a kontrolné súčty
  thaiszia/                 Thaiszia – Journal of Botany
    thaisziaTheme/          AKTÍVNA téma „Thaiszia“
    navrh/                  schválený návrh titulky
    overenie/               testy
  sic/                      Studia Iuridica Cassoviensia
    sicJournalTheme/        AKTÍVNA téma „SIC“
    obsah/, import/         texty a import čísla z pôvodného webu
  ateroskleroza/            Ateroskleróza
    atsJournalTheme/        AKTÍVNA téma „Ateroskleróza“
    obsah/, import/, navrh/ texty, import čísla 30 (2026) 3–4, schválený návrh
kontrola/                   týždenná automatická kontrola zmien v OJS (pre všetky témy)
.github/workflows/          spúšťač kontroly
```

Ďalší časopis dostane vlastný priečinok s rovnakým členením.
Každý priečinok má vlastný `README.md` s verziou, postupom nasadenia a históriou zmien.

## Prehľad tém

| Web | Priečinok | Názov v OJS | Verzia na serveri |
|---|---|---|---|
| Portál (celý web) | `portal/upjsPortalTheme/` | Portál vedeckých časopisov UPJŠ | 1.0.1 |
| Geographia Cassoviensis | `casopisy/gc/gcTheme/` | **GC** (aktívna) | 1.3.1 |
| Geographia Cassoviensis | `casopisy/gc/gcassTheme/` | Geographia Cassoviensis (záloha, vypnutá) | 1.3.0 |
| Geographia Cassoviensis | `casopisy/gc/archiv/gc2/` | GC2 – Geographia Cassoviensis (archív, vypnutá) | 1.0.0 |
| Thaiszia – Journal of Botany | `casopisy/thaiszia/thaisziaTheme/` | **Thaiszia** (aktívna; časopis zatiaľ vypnutý) | 1.0.2 |
| Studia Iuridica Cassoviensia | `casopisy/sic/sicJournalTheme/` | **SIC** (aktívna) | 1.0.2 |
| Ateroskleróza | `casopisy/ateroskleroza/atsJournalTheme/` | **Ateroskleróza** (aktívna; časopis zatiaľ vypnutý) | 1.0.2 |

## Pravidlá

1. Každá úprava témy ide najprv sem, so zvýšeným číslom `<release>` vo `version.xml`, až potom na portál.
   Repozitár tak vždy zodpovedá tomu, čo beží na journals.upjs.sk.
2. Na portál sa nová verzia nahráva cez *Pluginy › Pluginy tém › šípka pri téme › Aktualizovať*
   (nie „Nahrať nový plugin“ – ten existujúcu tému neprepíše).
3. Po nasadení: skontrolovať titulku, číslo, článok a vyhľadávanie v SK aj EN.

## Automatická kontrola zmien v OJS

Témy prepisujú niektoré šablóny jadra OJS (zoznam v `kontrola/sablony.txt`). Keď ich PKP opraví
(napríklad bezpečnostne), oprava sa do témy nedostane sama.

Raz týždenne (v pondelok ráno) beží GitHub Action **Kontrola OJS**:

1. porovná šablóny jadra vo vetve `stable-3_5_0` so základom, z ktorého témy vychádzajú
   (`kontrola/zaklad.txt`, prípadne vlastný základ pre jednotlivý súbor v 5. stĺpci `kontrola/sablony.txt`),
2. zistí, či PKP vydalo novšiu verziu OJS, než beží na portáli (`kontrola/sledovat.txt`),
3. ak je čo hlásiť, založí **Issue** so štítkom `kontrola-ojs` a s presným rozdielom (GitHub pošle e-mail).

Ručné spustenie: **Actions › Kontrola OJS › Run workflow**.

**Keď príde Issue:**
- *Zmenená šablóna:* zapracovať do témy, zvýšiť verziu, nasadiť, potom v `kontrola/sablony.txt`
  doplniť pri danom súbore aktuálny commit PKP ako vlastný základ (alebo posunúť `kontrola/zaklad.txt`) a Issue zavrieť.
- *Nová verzia OJS:* pred aktualizáciou OJS skontrolovať zmenené šablóny; po aktualizácii prepísať
  `NASADENA_VERZIA` v `kontrola/sledovat.txt`.
- *Prechod na OJS 3.6:* v `kontrola/sledovat.txt` zmeniť `VETVA=stable-3_6_0`.

Pôvodná téma GC (`gcassTheme`) sa nekontroluje – na serveri je len ako záloha.
