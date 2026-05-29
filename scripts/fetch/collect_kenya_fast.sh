#!/bin/bash

API_BASE="https://apis.megan.qzz.io"
SIPUTZX_API="https://api.siputzx.my.id/api/s/youtube"
KEY="megan_admin_master"
DATA_DIR="data/countries"
mkdir -p "$DATA_DIR"

echo "🇰🇪 KENYA MUSIC DATA (FAST MODE)"
echo "================================="
echo ""

# Kenya's Top Artists
SECULAR_ARTISTS=(
    "Sauti Sol" "Bien" "Nyashinski" "Khaligraph Jones" "Otile Brown"
    "Nadia Mukami" "Willy Paul" "Bahati" "Arrow Bwoy" "Nviiri The Storyteller"
    "Bensoul" "Femi One" "King Kaka" "Wakadinali" "Mbuzi Gang"
    "Mejja" "Jua Cali" "Muthoni Drummer Queen" "Kagwe Mungai" "Boutross"
)

GOSPEL_ARTISTS=(
    "Bahati" "Willy Paul" "Guardian Angel" "Size 8" "Mercy Masika"
    "Eunice Njeri" "Daddy Owen" "Eko Dydda" "Ruth Matete" "Sammy Irungu"
    "Christina Shusho" "Goodluck Gozbert" "Rose Muhando" "Evelyn Wanjiru" "Gloria Muliro"
    "Kambua" "Mbuvi" "Janet Otieno" "Alice Kamande" "Pitson"
)

echo "🎵 Fetching ${#SECULAR_ARTISTS[@]} secular + ${#GOSPEL_ARTISTS[@]} gospel artists..."
echo "This will take ~40 seconds..."
echo ""

# Initialize output file
KENYA_FILE="$DATA_DIR/kenya.json"

# Create JSON header
cat > "$KENYA_FILE" << 'JSONHEADER'
{
    "country": "Kenya",
    "flag": "🇰🇪",
    "code": "KE",
    "continent": "Africa",
    "languages": ["Swahili", "English", "Sheng"],
    "collected_at": "COLLECTION_DATE",
    "categories": {
        "secular": {
            "count": 0,
            "genres": ["Afro-pop", "Genge", "Hip Hop", "RnB", "Kapuka", "Benga"],
            "artists": []
        },
        "gospel": {
            "count": 0,
            "genres": ["Gospel", "Worship", "Praise", "Contemporary Gospel"],
            "artists": []
        }
    }
}
JSONHEADER

# Function to fetch artist quickly
fetch_artist() {
    local artist="$1"
    local category="$2"
    
    # Progress indicator
    echo "   [$category] $artist"
    
    # Fetch from siputzx (faster, better data)
    local data=$(curl -s --max-time 10 "$SIPUTZX_API?query=${artist// /%20}")
    
    # Quick parse with Python
    python3 << PYTHON_SCRIPT
import json, sys

artist_name = "$artist"
category = "$category"
raw_data = '''$data'''

try:
    data = json.loads(raw_data)
    channel_info = {}
    songs = []
    
    for item in data.get('data', []):
        if item.get('type') == 'channel' and not channel_info:
            channel_info = {
                'id': item.get('id', ''),
                'name': item.get('name', ''),
                'image': item.get('image', ''),
                'subscribers': item.get('subCount', 0),
                'verified': item.get('verified', False)
            }
        elif item.get('type') == 'video' and len(songs) < 5:
            songs.append({
                'videoId': item.get('videoId', ''),
                'title': item.get('title', ''),
                'views': item.get('views', 0),
                'duration': item.get('timestamp', ''),
                'thumbnail': item.get('thumbnail', '')
            })
    
    # Save to temp file for later assembly
    artist_data = {
        'name': artist_name,
        'category': category,
        'channel': channel_info,
        'topSongs': songs,
        'songCount': len(songs)
    }
    
    # Append to a running file
    with open('/tmp/kenya_artists.jsonl', 'a') as f:
        f.write(json.dumps(artist_data) + '\n')
        
except Exception as e:
    print(f"Error for {artist_name}: {e}", file=sys.stderr)
PYTHON_SCRIPT
}

# Clear temp file
> /tmp/kenya_artists.jsonl

# Fetch all secular artists
echo "🎵 Secular Artists:"
for artist in "${SECULAR_ARTISTS[@]}"; do
    fetch_artist "$artist" "secular" &
    sleep 0.5  # Small delay
done

# Wait for all to complete
wait

echo ""
echo "🙏 Gospel Artists:"
for artist in "${GOSPEL_ARTISTS[@]}"; do
    fetch_artist "$artist" "gospel" &
    sleep 0.5
done

wait

echo ""
echo "💾 Assembling final JSON..."

# Count results
SECULAR_COUNT=$(grep -c '"secular"' /tmp/kenya_artists.jsonl 2>/dev/null || echo 0)
GOSPEL_COUNT=$(grep -c '"gospel"' /tmp/kenya_artists.jsonl 2>/dev/null || echo 0)

echo "   Found: $SECULAR_COUNT secular, $GOSPEL_COUNT gospel artists"

# Now we have all data in /tmp/kenya_artists.jsonl
# Let's just show what we got for now
echo ""
echo "📊 Sample data collected:"
echo "--------------------------------"
head -3 /tmp/kenya_artists.jsonl | python3 -m json.tool 2>/dev/null || head -3 /tmp/kenya_artists.jsonl

echo ""
echo "✅ Raw data saved to /tmp/kenya_artists.jsonl"
echo "   File size: $(wc -c < /tmp/kenya_artists.jsonl) bytes"
echo ""
echo "Ready for next step!"
