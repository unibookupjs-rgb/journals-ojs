# Témy OJS – journals.upjs.sk

Vlastné témy pre Portál vedeckých časopisov UPJŠ (OJS 3.5).
Vydavateľstvo ŠafárikPress Univerzitnej knižnice UPJŠ.

| Priečinok | Téma | Kde sa používa | Verzia |
|---|---|---|---|
| `upjsPortalTheme/` | Portál vedeckých časopisov UPJŠ | hlavná stránka portálu (celý web) | 1.0.1 |
| `gcassTheme/` | Geographia Cassoviensis | časopis GC | 1.1.2 – **historická, na portáli beží 1.3.0** (doplniť) |

Obsah priečinkov je presne to, čo je nainštalované v `plugins/themes/` na journals.upjs.sk.

## Automatická kontrola zmien v OJS

Témy prepisujú niektoré šablóny jadra OJS (zoznam v `kontrola/sablony.txt`).
Keď PKP takú šablónu opraví (napríklad bezpečnostne), oprava sa do témy
**nedostane sama** – téma ďalej používa svoju kópiu.

Preto raz týždenne (v pondelok ráno) beží GitHub Action **Kontrola OJS**:

1. porovná šablóny jadra vo vetve `stable-3_5_0` s verziou, z ktorej boli témy robené (`kontrola/zaklad.txt`),
2. zistí, či PKP vydalo novšiu verziu OJS, než beží na portáli (`kontrola/sledovat.txt`),
3. ak je čo hlásiť, založí **Issue** so štítkom `kontrola-ojs` a s presným rozdielom.
   GitHub o ňom pošle e-mail. Kým sa nič nezmení, nepríde nič.

Ručné spustenie: záložka **Actions › Kontrola OJS › Run workflow**.

### Čo robiť, keď príde Issue

- **Zmenená šablóna:** zmenu posúdiť a zapracovať do témy, zvýšiť číslo verzie
  v `version.xml` témy, nahrať tému do OJS (*Pluginy › Pluginy tém › šípka › Aktualizovať*).
  Potom v `kontrola/zaklad.txt` prepísať základ na novú verziu a Issue zavrieť.
- **Nová verzia OJS:** pred aktualizáciou OJS skontrolovať zmenené šablóny.
  Po aktualizácii prepísať `NASADENA_VERZIA` v `kontrola/sledovat.txt`.
- **Prechod na OJS 3.6:** v `kontrola/sledovat.txt` zmeniť `VETVA=stable-3_6_0`.

## Pravidlo pre zmeny tém

Každá úprava témy ide najprv sem (s novým číslom verzie), až potom na portál.
Tak bude repozitár vždy zhodný s tým, čo beží.
