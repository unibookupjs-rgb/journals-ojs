#!/usr/bin/env bash
# Kontrola, či PKP zmenilo šablóny jadra OJS, ktoré prepisujú naše témy,
# a či vyšla novšia verzia OJS, než beží na portáli.
#
# Spúšťa ju GitHub Action (.github/workflows/kontrola-ojs.yml) raz týždenne.
# Dá sa spustiť aj ručne:  bash kontrola/skontroluj.sh
# Výsledok zapíše do vystup/sprava.md; ak je čo hlásiť, vytvorí aj vystup/treba-konat.
set -euo pipefail
cd "$(dirname "$0")/.."

# shellcheck disable=SC1091
source <(grep -E '^(VETVA|NASADENA_VERZIA)=' kontrola/sledovat.txt)

mkdir -p vystup
rm -f vystup/sprava.md vystup/treba-konat
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

raw() { # repo ref path out -> 0 ak súbor existuje
  local code
  code=$(curl -sS -L -o "$4" -w '%{http_code}' "https://raw.githubusercontent.com/pkp/$1/$2/$3")
  [ "$code" = 200 ]
}

zaklad() { awk -F'|' -v r="$1" '!/^#/ { gsub(/ /,"",$1); gsub(/ /,"",$2); if ($1==r) print $2 }' kontrola/zaklad.txt; }

zmeny=""
pocet=0
while IFS='|' read -r tema sablona repo cesta vlastny; do
  [[ -z "${tema// }" || "$tema" =~ ^# ]] && continue
  tema=$(echo "$tema" | xargs); sablona=$(echo "$sablona" | xargs)
  repo=$(echo "$repo" | xargs); cesta=$(echo "$cesta" | xargs)
  ref=$(zaklad "$repo")
  vlastny=$(echo "${vlastny:-}" | xargs)
  [ -n "$vlastny" ] && ref="$vlastny"   # téma už obsahuje zmeny jadra až po tento commit
  vetva="$VETVA"
  stary="$tmp/stary"; novy="$tmp/novy"
  if ! raw "$repo" "$ref" "$cesta" "$stary"; then
    zmeny+=$'\n'"### ⚠️ $tema – $sablona"$'\n'"Základná verzia súboru \`$repo/$cesta\` ($ref) sa nedá stiahnuť."$'\n'
    pocet=$((pocet+1)); continue
  fi
  if ! raw "$repo" "$vetva" "$cesta" "$novy"; then
    zmeny+=$'\n'"### ⚠️ $tema – $sablona"$'\n'"Súbor \`$repo/$cesta\` vo vetve \`$vetva\` neexistuje (premenovaný alebo odstránený)."$'\n'
    pocet=$((pocet+1)); continue
  fi
  if ! cmp -s "$stary" "$novy"; then
    pocet=$((pocet+1))
    zmeny+=$'\n'"### $tema – \`$sablona\`"$'\n'
    zmeny+="Jadro: \`pkp/$repo/$cesta\`, zmena medzi \`$ref\` a \`$vetva\`:"$'\n\n'
    zmeny+='```diff'$'\n'"$(diff -u --label "$ref" --label "$vetva" "$stary" "$novy" | head -200 || true)"$'\n''```'$'\n'
  fi
done < kontrola/sablony.txt

# Najnovšia vydaná verzia OJS (3.5.x aj 3.6+)
najnovsia=$(git ls-remote --tags --refs https://github.com/pkp/ojs \
  | awk -F/ '{print $3}' | grep -E '^3_[5-9]_[0-9]+-[0-9]+$' | sort -V | tail -1)

{
  echo "# Kontrola tém OJS – $(date -u +%Y-%m-%d)"
  echo
  echo "- Na portáli beží: **${NASADENA_VERZIA//_/.}**"
  echo "- Najnovšia verzia OJS od PKP: **${najnovsia//_/.}**"
  echo "- Sledovaná vetva: \`$VETVA\`"
  echo
  if [ "$najnovsia" != "$NASADENA_VERZIA" ]; then
    echo "## Vyšla novšia verzia OJS"
    echo "Portál beží na ${NASADENA_VERZIA//_/.}, PKP vydalo ${najnovsia//_/.}. Pred aktualizáciou OJS si prezrite zmeny šablón nižšie."
    echo "Po aktualizácii OJS prepíšte \`NASADENA_VERZIA\` v \`kontrola/sledovat.txt\`."
    echo
  fi
  if [ "$pocet" -gt 0 ]; then
    echo "## Zmenené šablóny jadra, ktoré prepisujú naše témy ($pocet)"
    echo "Tieto zmeny sa do tém **nedostanú automaticky**. Treba ich posúdiť a prípadne zapracovať do tém."
    echo "Po zapracovaní prepíšte základ v \`kontrola/zaklad.txt\` na novú verziu."
    echo "$zmeny"
  else
    echo "Žiadna zo šablón, ktoré témy prepisujú, sa v jadre nezmenila."
  fi
} > vystup/sprava.md

if [ "$pocet" -gt 0 ] || [ "$najnovsia" != "$NASADENA_VERZIA" ]; then
  echo "$najnovsia|$pocet" > vystup/treba-konat
fi
cat vystup/sprava.md
