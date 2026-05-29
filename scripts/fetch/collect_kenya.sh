#!/bin/bash

API_BASE="https://apis.megan.qzz.io"
SIPUTZX_API="https://api.siputzx.my.id/api/s/youtube"
KEY="megan_admin_master"
DATA_DIR="data/countries"

mkdir -p "$DATA_DIR"

echo "🇰🇪 COLLECTING KENYA MUSIC DATA"
echo "================================"
echo ""

# Kenya's Popular Artists (Secular & Gospel)
SECULAR_ARTISTS=(
    "Sauti Sol"
    "Bien"
    "Nyashinski"
    "Khaligraph Jones"
    "Otile Brown"
    "Nadia Mukami"
    "Willy Paul"
    "Bahati"
    "Arrow Bwoy"
    "Nviiri The Storyteller"
    "Bensoul"
    "Femi One"
    "King Kaka"
    "Wakadinali"
    "Mbuzi Gang"
    "Mejja"
    "Jua Cali"
    "Muthoni Drummer Queen"
    "Kagwe Mungai"
    "Boutross"
    "Ndovu Kuu"
    "Okello Max"
    "Charisma"
    "Masauti"
    "Guardian Angel"
    "Sammy Irungu"
    "Shiru wa GP"
    "Samidoh"
    "Joyce Wa Mama"
    "Phylis Mbuthia"
    "Jose Gatutura"
    "Ben Githae"
    "Ruth Matete"
    "Size 8"
    "Eunice Njeri"
    "Daddy Owen"
    "Mercy Masika"
    "Eko Dydda"
    "Juliani"
    "Christina Shusho"
    "Goodluck Gozbert"
    "Rose Muhando"
    "Florence Andenyi"
    "Kwaya Ya Mtakatifu"
    "Charles Kikosi"
    "Christopher Mwahangila"
    "Upendo Nkone"
    "Martha Mwaipaja"
    "Paul Clement"
    "Sarah K"
)

GOSPEL_ARTISTS=(
    "Bahati"
    "Willy Paul"
    "Guardian Angel"
    "Size 8"
    "Mercy Masika"
    "Eunice Njeri"
    "Daddy Owen"
    "Eko Dydda"
    "Ruth Matete"
    "Sammy Irungu"
    "Shiru wa GP"
    "Ben Githae"
    "Jose Gatutura"
    "Phylis Mbuthia"
    "Florence Andenyi"
    "Kwaya Ya Mtakatifu"
    "Christina Shusho"
    "Goodluck Gozbert"
    "Rose Muhando"
    "Christopher Mwahangila"
    "Upendo Nkone"
    "Martha Mwaipaja"
    "Paul Clement"
    "Sarah K"
    "Evelyn Wanjiru"
    "Gloria Muliro"
    "Kambua"
    "Mbuvi"
    "Janet Otieno"
    "Alice Kamande"
    "Makena"
    "Mercylinah"
    "Beatrice Ndung'u"
    "Annastacia Mukabwa"
    "Pitson"
    "Kanjii Mbugua"
    "M.O.G"
    "Timeless Noel"
    "Moji Short Baba"
    "Kezy"
    "Zoravo"
    "Nimo Gachuiri"
    "Dafari"
    "Muthaka"
    "Keziah Kariuki"
    "Maali"
    "Krystal K"
    "Nelly K"
    "Sophy Vybz"
    "Lydia Ndwiga"
)

fetch_artist_data() {
    local artist="$1"
    echo "   🎤 Fetching: $artist"
    
    # Search on both APIs for richer data
    local siputzx_results=$(curl -s "$SIPUTZX_API?query=${artist// /%20}")
    local megan_results=$(curl -s "$API_BASE/api/music/search?q=${artist// /%20}&apikey=$KEY")
    
    # Extract channel info from siputzx (has better artist data)
    local channel_image=""
    local channel_id=""
    local subscriber_count=""
    
    # Parse siputzx for channel data
    local channel_data=$(echo "$siputzx_results" | python3 -c "
import json, sys
try:
    data = json.load(sys.stdin)
    for item in data.get('data', []):
        if item.get('type') == 'channel':
            print(json.dumps({
                'id': item.get('id', ''),
                'image': item.get('image', ''),
                'subCount': item.get('subCount', 0),
                'verified': item.get('verified', False),
                'name': item.get('name', '')
            }))
            break
except: pass
" 2>/dev/null)
    
    # Parse siputzx for top songs (video type only)
    local songs=$(echo "$siputzx_results" | python3 -c "
import json, sys
try:
    data = json.load(sys.stdin)
    songs = []
    for item in data.get('data', []):
        if item.get('type') == 'video':
            songs.append({
                'videoId': item.get('videoId', ''),
                'title': item.get('title', ''),
                'views': item.get('views', 0),
                'duration': item.get('timestamp', ''),
                'thumbnail': item.get('thumbnail', ''),
                'url': item.get('url', '')
            })
    print(json.dumps(songs[:5]))
except: print('[]')
" 2>/dev/null)
    
    # Return compiled artist data
    echo "{
        \"name\": \"$artist\",
        \"channel\": $channel_data,
        \"topSongs\": $songs,
        \"collected_at\": \"$(date -u +"%Y-%m-%dT%H:%M:%SZ")\"
    }"
}

# Initialize Kenya JSON
KENYA_FILE="$DATA_DIR/kenya.json"

echo "🎵 Collecting Secular Artists..."
echo "--------------------------------"
SECULAR_DATA="["
first=true
for artist in "${SECULAR_ARTISTS[@]}"; do
    if [ "$first" = false ]; then
        SECULAR_DATA+=","
    fi
    SECULAR_DATA+=$(fetch_artist_data "$artist")
    first=false
    sleep 1  # Rate limiting
done
SECULAR_DATA+="]"

echo ""
echo "🙏 Collecting Gospel Artists..."
echo "--------------------------------"
GOSPEL_DATA="["
first=true
for artist in "${GOSPEL_ARTISTS[@]}"; do
    if [ "$first" = false ]; then
        GOSPEL_DATA+=","
    fi
    GOSPEL_DATA+=$(fetch_artist_data "$artist")
    first=false
    sleep 1
done
GOSPEL_DATA+="]"

echo ""
echo "💾 Saving Kenya data..."

cat > "$KENYA_FILE" << JSONEND
{
    "country": "Kenya",
    "flag": "🇰🇪",
    "code": "KE",
    "continent": "Africa",
    "languages": ["Swahili", "English", "Sheng"],
    "collected_at": "$(date -u +"%Y-%m-%dT%H:%M:%SZ")",
    "categories": {
        "secular": {
            "count": ${#SECULAR_ARTISTS[@]},
            "genres": ["Afro-pop", "Genge", "Hip Hop", "RnB", "Kapuka", "Benga"],
            "artists": $SECULAR_DATA
        },
        "gospel": {
            "count": ${#GOSPEL_ARTISTS[@]},
            "genres": ["Gospel", "Worship", "Praise", "Contemporary Gospel"],
            "artists": $GOSPEL_DATA
        }
    }
}
JSONEND

echo ""
echo "✅ Kenya data saved to $KENYA_FILE"
echo "📊 Stats:"
echo "   Secular artists: ${#SECULAR_ARTISTS[@]}"
echo "   Gospel artists: ${#GOSPEL_ARTISTS[@]}"
echo ""

