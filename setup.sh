#!/usr/bin/env bash
#
# setup.sh - Interactief invullen van placeholders in template/
#
# Gebruik: ./setup.sh
#
# Werkt vanuit de repo-root, leest template/ in, vraagt waarden,
# en genereert een nieuwe map met ingevulde site.

set -e

# Kleuren
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

if [ ! -d "template" ]; then
  printf "%bFout: dit script moet draaien vanuit de repo-root (waar template/ staat).%b\n" "$RED" "$NC"
  exit 1
fi

printf "%bPersonal Entity Hub Template - Setup%b\n" "$BLUE" "$NC"
echo "Vul de waarden in. Druk Enter om over te slaan (kun je later aanpassen)."
echo ""

# Hulpfunctie voor input met validatie
# Gebruikt read -r -e: -r voorkomt backslash-interpretatie,
# -e geeft readline-support zodat pijltoetsen werken.
ask() {
  local prompt="$1"
  local varname="$2"
  local default="$3"
  local validator="$4"
  local value

  while true; do
    if [ -n "$default" ]; then
      printf "%b%s%b [%s]: " "$YELLOW" "$prompt" "$NC" "$default"
      IFS= read -r -e value
      value="${value:-$default}"
    else
      printf "%b%s%b: " "$YELLOW" "$prompt" "$NC"
      IFS= read -r -e value
    fi

    if [ -z "$value" ]; then
      eval "$varname=''"
      break
    fi

    case "$validator" in
      "domein")
        if [[ "$value" =~ ^https?:// ]] || [[ "$value" =~ /$ ]] || [[ "$value" =~ ^www\. ]]; then
          printf "%b  Geen https:// of trailing slash. Voorbeeld: voornaamachternaam.nl%b\n" "$RED" "$NC"
          continue
        fi
        if ! [[ "$value" =~ ^[a-z0-9-]+\.[a-z]{2,}$ ]]; then
          printf "%b  Domein lijkt ongeldig. Voorbeeld: voornaamachternaam.nl%b\n" "$RED" "$NC"
          continue
        fi
        ;;
      "email")
        if ! [[ "$value" =~ ^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$ ]]; then
          printf "%b  E-mail lijkt ongeldig.%b\n" "$RED" "$NC"
          continue
        fi
        ;;
      "url")
        if ! [[ "$value" =~ ^https?:// ]]; then
          printf "%b  URL moet beginnen met https:// of http://%b\n" "$RED" "$NC"
          continue
        fi
        ;;
      "datum")
        if ! [[ "$value" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]]; then
          printf "%b  Datum-formaat: YYYY-MM-DD (bv 2026-05-13)%b\n" "$RED" "$NC"
          continue
        fi
        ;;
    esac

    eval "$varname=\"\$value\""
    break
  done
}

# Persoonsgegevens
printf "%b-- Persoonsgegevens --%b\n" "$BLUE" "$NC"
ask "Voornaam" VOORNAAM "" ""
ask "Achternaam" ACHTERNAAM "" ""
NAAM="$VOORNAAM $ACHTERNAAM"
echo "  Volledige naam: $NAAM"
echo ""

# Site-info
printf "%b-- Site-info --%b\n" "$BLUE" "$NC"
ask "Domeinnaam (zonder https:// of www)" DOMEIN "" "domein"
ask "Hoofdtagline (1 zin, geen marketing-fluff)" TAGLINE "" ""
ask "Beschrijving voor meta-tags (1 zin)" BESCHRIJVING "" ""
ask "Jobtitel" JOBTITLE "" ""
echo ""

# Foto en contact
printf "%b-- Contact en foto --%b\n" "$BLUE" "$NC"
FOTO_DEFAULT="$(printf "%s-%s" "$VOORNAAM" "$ACHTERNAAM" | tr '[:upper:]' '[:lower:]').jpg"
ask "Bestandsnaam portretfoto in img/" FOTO_BESTAND "$FOTO_DEFAULT" ""
ask "E-mailadres" EMAIL_PRIMARY "" "email"
ask "Woonplaats / stad" STAD "" ""
ask "Land-code (NL/BE/DE/etc)" LAND_CODE "NL" ""
echo ""

# Profielen
printf "%b-- Externe profielen (Enter om over te slaan) --%b\n" "$BLUE" "$NC"
ask "LinkedIn URL" LINKEDIN_URL "" "url"
ask "GitHub URL" GITHUB_URL "" "url"
echo ""

# Bedrijfsgegevens
printf "%b-- Bedrijfsgegevens --%b\n" "$BLUE" "$NC"
ask "Bedrijfsnaam (kort)" BEDRIJF_NAAM "" ""
ask "Bedrijfsnaam (formeel, bv B.V.)" BEDRIJF_LEGAL "$BEDRIJF_NAAM" ""
ask "KvK-nummer (Enter om over te slaan)" KVK_NUMMER "" ""
echo ""

# Datum
printf "%b-- Datum --%b\n" "$BLUE" "$NC"
TODAY=$(date +%Y-%m-%d)
ask "Publicatiedatum (YYYY-MM-DD)" DATE_PUBLISHED "$TODAY" "datum"
DATE_MODIFIED="$DATE_PUBLISHED"
JAAR=$(echo "$DATE_PUBLISHED" | cut -d'-' -f1)
echo ""

# Credit-link
printf "%b-- Credit-link --%b\n" "$BLUE" "$NC"
echo "Standaard staat er een subtiele link in de footer naar de template-repo."
echo "Dit helpt de template vindbaar te maken voor anderen, maar mag weg."
printf "%bPlaats credit-link in footer?%b [Y/n]: " "$YELLOW" "$NC"
IFS= read -r -e credit_answer
if [ "$credit_answer" = "n" ] || [ "$credit_answer" = "N" ]; then
  PLAATS_CREDIT="nee"
else
  PLAATS_CREDIT="ja"
fi
echo ""

# Output-map naam
printf "%b-- Output --%b\n" "$BLUE" "$NC"
OUTPUT_DEFAULT="$DOMEIN"
ask "Naam van de output-map" OUTPUT_DIR "$OUTPUT_DEFAULT" ""

if [ -d "$OUTPUT_DIR" ]; then
  printf "%bMap '%s' bestaat al. Verwijder hem eerst of kies een andere naam.%b\n" "$RED" "$OUTPUT_DIR" "$NC"
  exit 1
fi

echo ""
printf "%bKlaar om te genereren in: %s/%b\n" "$YELLOW" "$OUTPUT_DIR" "$NC"
printf "Doorgaan? [y/N]: "
IFS= read -r confirm
if [ "$confirm" != "y" ] && [ "$confirm" != "Y" ]; then
  echo "Afgebroken."
  exit 0
fi

# Kopieer template/ naar nieuwe map
cp -r template "$OUTPUT_DIR"

# Hernoem de portret-placeholder naar het juiste bestand
# en update de src in alle HTML-bestanden
if [ -f "$OUTPUT_DIR/img/portret-placeholder.svg" ]; then
  mv "$OUTPUT_DIR/img/portret-placeholder.svg" "$OUTPUT_DIR/img/$FOTO_BESTAND"
  find "$OUTPUT_DIR" -type f -name "*.html" | while read -r file; do
    sed -i.bak "s|portret-placeholder.svg|$FOTO_BESTAND|g" "$file"
    rm -f "$file.bak"
  done
fi

# Replace placeholders in alle bestanden
find "$OUTPUT_DIR" -type f \( -name "*.html" -o -name "*.xml" -o -name "*.txt" -o -name "*.md" -o -name "*.webmanifest" -o -name "*.json" \) | while read -r file; do
  sed -i.bak \
    -e "s|\[NAAM\]|$NAAM|g" \
    -e "s|\[VOORNAAM\]|$VOORNAAM|g" \
    -e "s|\[ACHTERNAAM\]|$ACHTERNAAM|g" \
    -e "s|\[TAGLINE\]|$TAGLINE|g" \
    -e "s|\[BESCHRIJVING\]|$BESCHRIJVING|g" \
    -e "s|\[DOMEIN\]|$DOMEIN|g" \
    -e "s|\[FOTO_BESTAND\]|$FOTO_BESTAND|g" \
    -e "s|\[JOBTITLE\]|$JOBTITLE|g" \
    -e "s|\[EMAIL_PRIMARY\]|$EMAIL_PRIMARY|g" \
    -e "s|\[STAD\]|$STAD|g" \
    -e "s|\[LAND_CODE\]|$LAND_CODE|g" \
    -e "s|\[LINKEDIN_URL\]|$LINKEDIN_URL|g" \
    -e "s|\[GITHUB_URL\]|$GITHUB_URL|g" \
    -e "s|\[BEDRIJF_NAAM\]|$BEDRIJF_NAAM|g" \
    -e "s|\[BEDRIJF_LEGAL\]|$BEDRIJF_LEGAL|g" \
    -e "s|\[KVK_NUMMER\]|$KVK_NUMMER|g" \
    -e "s|\[DATE_PUBLISHED\]|$DATE_PUBLISHED|g" \
    -e "s|\[DATE_MODIFIED\]|$DATE_MODIFIED|g" \
    -e "s|\[JAAR\]|$JAAR|g" \
    "$file"
  rm -f "$file.bak"
done

# Credit-link afhandelen
if [ "$PLAATS_CREDIT" = "nee" ]; then
  # Verwijder alles tussen CREDIT_START en CREDIT_END (inclusief markers)
  find "$OUTPUT_DIR" -type f -name "*.html" | while read -r file; do
    awk '
      /<!-- CREDIT_START -->/ { skip=1; next }
      /<!-- CREDIT_END -->/ { skip=0; next }
      !skip
    ' "$file" > "$file.tmp" && mv "$file.tmp" "$file"
  done
else
  # Behoud de credit-block, verwijder alleen de marker-comments
  find "$OUTPUT_DIR" -type f -name "*.html" | while read -r file; do
    awk '
      /<!-- CREDIT_START -->/ { next }
      /<!-- CREDIT_END -->/ { next }
      { print }
    ' "$file" > "$file.tmp" && mv "$file.tmp" "$file"
  done
fi

echo ""
printf "%bKlaar! Site gegenereerd in: %s/%b\n" "$GREEN" "$OUTPUT_DIR" "$NC"
echo ""
if [ "$PLAATS_CREDIT" = "ja" ]; then
  echo "Credit-link naar de template staat in de footer."
else
  echo "Credit-link is weggelaten op jouw verzoek."
fi
echo ""
echo "Volgende stappen:"
echo "  1. cd $OUTPUT_DIR"
echo "  2. Voeg je portretfoto toe als img/$FOTO_BESTAND (800x800 JPG)"
echo "  3. Genereer favicon-bestanden via realfavicongenerator.net en plaats in root"
echo "  4. Schrijf je bio, projecten, en werkwijze in index.html"
echo "     LET OP: alle TODO-teksten zijn placeholders, vervang volledig zodat"
echo "     je geen lege of opvul-content publiceert."
echo "  5. Test lokaal via Live Server in VS Code"
echo "  6. Push naar GitHub en deploy via Cloudflare Pages"
echo ""
echo "Open index.html in een editor om te beginnen."
