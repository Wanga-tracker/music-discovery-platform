#!/bin/bash

SIPUTZX_API="https://api.siputzx.my.id/api/s/youtube"
DATA_DIR="data/countries"
RAW_DIR="data/raw/kenya"
mkdir -p "$DATA_DIR" "$RAW_DIR"

echo "🇰🇪 KENYA MUSIC DATA v2"
echo "========================"
echo ""

SECULAR_ARTISTS=(
    "Sauti Sol" "Bien" "Nyashinski" "Khaligraph Jones" "Otile Brown"
    "Nadia Mukami" "Willy Paul" "Arrow Bwoy" "Nviiri The Storyteller"
    "Bensoul" "Femi One" "King Kaka" "Wakadinali" "Mbuzi Gang"
    "Mejja" "Jua Cali" "Muthoni Drummer Queen" "Kagwe Mungai" "Boutross"
    "Ndovu Kuu" "Okello Max" "Masauti" "Samidoh" "Joyce Wa Mama"
    "Jose Gatutura" "Shiru wa GP" "Phylis Mbuthia"
)

GOSPEL_ARTISTS=(
    "Bahati" "Willy Paul" "Guardian Angel" "Size 8" "Mercy Masika"
    "Eunice Njeri" "Daddy Owen" "Eko Dydda" "Ruth Matete" "Sammy Irungu"
    "Christina Shusho" "Goodluck Gozbert" "Rose Muhando" "Evelyn Wanjiru" "Gloria Muliro"
    "Kambua" "Mbuvi" "Janet Otieno" "Alice Kamande" "Pitson"
    "M.O.G" "Timeless Noel" "Moji Short Baba" "Dafari" "Nimo Gachuiri"
)

fetch_raw() {
    local artist="$1"
    local category="$2"
    local safe_name="${artist// /_}"
    local raw_file="$RAW_DIR/${category}_${safe_name}.json"
    
    echo "   [$category] $artist"
    
    # Fetch and save raw response
    curl -s --max-time 10 "$SIPUTZX_API?query=${artist// /%20}" > "$raw_file"
    
    # Check if we got valid data
    local size=$(wc -c < "$raw_file")
    if [ "$size" -lt 100 ]; then
        echo "     ⚠️  Small response ($size bytes)"
    else
        echo "     ✅ $size bytes"
    fi
}

echo "📥 Downloading raw API responses..."
echo ""

# Secular
echo "🎵 Secular Artists (${#SECULAR_ARTISTS[@]}):"
for artist in "${SECULAR_ARTISTS[@]}"; do
    fetch_raw "$artist" "secular"
    sleep 0.3
done

echo ""
echo "🙏 Gospel Artists (${#GOSPEL_ARTISTS[@]}):"
for artist in "${GOSPEL_ARTISTS[@]}"; do
    fetch_raw "$artist" "gospel"
    sleep 0.3
done

echo ""
echo "✅ Raw data saved to $RAW_DIR/"
echo "   Files: $(ls "$RAW_DIR" | wc -l)"
echo ""
echo "Now run the processing script!"
