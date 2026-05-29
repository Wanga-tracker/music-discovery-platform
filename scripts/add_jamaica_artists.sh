#!/bin/bash

SIPUTZX="https://api.siputzx.my.id/api/s/youtube"
DATA_DIR="data/countries"
RAW_DIR="data/raw/jamaica"

mkdir -p "$RAW_DIR"

echo "🇯🇲 COLLECTING JAMAICA ARTISTS VIA SIPUTZX"
echo "=========================================="

# Jamaican artists to search
ARTISTS=(
    "Bob Marley" "Sean Paul" "Shaggy" "Sean Kingston" "Vybz Kartel"
    "Popcaan" "Alkaline" "Shenseea" "Koffee" "Chronixx"
    "Protoje" "Damian Marley" "Stephen Marley" "Ziggy Marley" "Peter Tosh"
    "Jimmy Cliff" "Toots and The Maytals" "Desmond Dekker" "Buju Banton"
    "Bounty Killer" "Beenie Man" "Elephant Man" "Lady Saw" "Spice"
    "Mavado" "Busy Signal" "Aidonia" "Masicka" "Tommy Lee Sparta"
    "Jah Cure" "Beres Hammond" "Richie Spice" "Tarrus Riley" "Etana"
    "Queen Ifrica" "Capleton" "Sizzla" "Cocoa Tea" "Barrington Levy"
)

for artist in "${ARTISTS[@]}"; do
    safe_name="${artist// /_}"
    file="$RAW_DIR/${safe_name}.json"
    
    # Skip if already downloaded
    if [ -f "$file" ] && [ $(wc -c < "$file") -gt 1000 ]; then
        echo "   ✅ $artist (cached)"
        continue
    fi
    
    echo "   🔍 $artist"
    curl -s --max-time 15 "$SIPUTZX?query=${artist// /%20}" > "$file"
    sleep 1
done

echo ""
echo "✅ Collected $(ls $RAW_DIR | wc -l) Jamaican artists"
echo ""
echo "Now process them into the country JSON..."
