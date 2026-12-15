# Portál vedeckých časopisov UPJŠ – téma hlavnej stránky

Web: https://journals.upjs.sk/ (rozcestník všetkých časopisov, SK/EN)

| Priečinok | Čo to je | Stav na serveri |
|---|---|---|
| `upjsPortalTheme/` | téma portálu – plugin `plugins/themes/upjsPortalTheme` | aktívna pre portál, verzia 1.0.1 (13. 11. 2026), súbory zhodné so serverom |

Zapína sa v *Administrácia › Nastavenia portálu › Vzhľad › Téma*. Časopisy majú vlastné témy (`../casopisy/`).

## Nasadenie novej verzie

1. Upraviť `upjsPortalTheme/`, zvýšiť `<release>` vo `version.xml`.
2. `tar czf upjsPortalTheme-X.Y.Z.tar.gz upjsPortalTheme`
3. Portál (správca portálu): *Administrácia › Nastavenia portálu › Pluginy › téma › šípka › Aktualizovať*.
4. Vymazať cache šablón (*Administrácia*) a skontrolovať úvodnú stránku v SK aj EN, na mobile aj počítači.
