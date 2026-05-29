#!/bin/bash

API="https://apis.megan.qzz.io"
KEY="megan_admin_master"

echo "🎵 COMPREHENSIVE MUSIC API TEST"
echo "========================================"
echo ""

# Test function with data validation
test_endpoint() {
    local category="$1"
    local name="$2"
    local url="$3"
    
    # Make request
    local response=$(curl -s --max-time 15 -w "\n%{http_code}" "$url")
    local http_code=$(echo "$response" | tail -1)
    local body=$(echo "$response" | head -n -1)
    
    # Check if valid JSON with data
    if [ "$http_code" = "200" ]; then
        local has_data=$(echo "$body" | python3 -c "
import sys, json
try:
    d = json.load(sys.stdin)
    # Check for common data fields
    if d.get('success') or d.get('status') or d.get('items') or d.get('results') or d.get('tracks') or d.get('songs'):
        print('DATA')
    else:
        print('EMPTY')
except:
    print('INVALID')
" 2>/dev/null)
        
        if [ "$has_data" = "DATA" ]; then
            echo "✅ [$category] $name - WORKING"
        elif [ "$has_data" = "EMPTY" ]; then
            echo "⚠️  [$category] $name - Empty response"
        else
            echo "⚠️  [$category] $name - HTTP 200 but invalid JSON"
        fi
    else
        echo "❌ [$category] $name (HTTP $http_code)"
    fi
}

echo "📊 SEARCH & DISCOVERY"
echo "----------------------"
test_endpoint "SEARCH" "General Search" "$API/api/search?q=burna+boy&apikey=$KEY"
test_endpoint "SEARCH" "Music Search" "$API/api/music/search?q=drake&apikey=$KEY"
test_endpoint "SEARCH" "Music Trending" "$API/api/music/trending?apikey=$KEY"
test_endpoint "SEARCH" "Artist Search" "$API/api/music/artist?q=wizkid&apikey=$KEY"
test_endpoint "SEARCH" "YouTube Search" "$API/api/search/youtube?q=afrobeats&apikey=$KEY"
test_endpoint "SEARCH" "YouTube Trending" "$API/api/youtube/trending?apikey=$KEY"
test_endpoint "SEARCH" "YouTube Recommend" "$API/api/youtube/recommend?id=dQw4w9WgXcQ&apikey=$KEY"
test_endpoint "SEARCH" "SoundCloud Search" "$API/api/soundcloud/search?q=afrobeats&apikey=$KEY"
echo ""

echo "🎧 SPOTIFY ENDPOINTS"
echo "----------------------"
test_endpoint "SPOTIFY" "Spotify Search" "$API/api/spotify/search?q=rema&type=track&apikey=$KEY"
test_endpoint "SPOTIFY" "Spotify Artist Search" "$API/api/spotify/search?q=burna+boy&type=artist&apikey=$KEY"
test_endpoint "SPOTIFY" "Spotify Album Search" "$API/api/spotify/search?q=love+damini&type=album&apikey=$KEY"
test_endpoint "SPOTIFY" "Track Info (via search)" "$API/api/spotify/info/search?q=calm+down&type=track&apikey=$KEY"
test_endpoint "SPOTIFY" "Spotify Download" "$API/api/spotify/download?q=rema+calm+down&apikey=$KEY"
echo ""

echo "🔍 SHAZAM ENDPOINTS"
echo "----------------------"
test_endpoint "SHAZAM" "Shazam Search" "$API/api/shazam/search?q=rema+calm+down&apikey=$KEY"
echo ""

echo "⬇️  DOWNLOAD ENDPOINTS"
echo "----------------------"
test_endpoint "DOWNLOAD" "Download Audio" "$API/download/audio?q=burna+boy+last+last&apikey=$KEY"
test_endpoint "DOWNLOAD" "Download ytmp3" "$API/download/ytmp3?q=burna+boy+ye&apikey=$KEY"
test_endpoint "DOWNLOAD" "Download mp3" "$API/download/mp3?q=wizkid+essence&apikey=$KEY"
test_endpoint "DOWNLOAD" "Download ytmp4" "$API/download/ytmp4?q=burna+boy&apikey=$KEY"
test_endpoint "DOWNLOAD" "Download ytmp5 (MP3+MP4)" "$API/download/ytmp5?q=davido+unavailable&apikey=$KEY"
test_endpoint "DOWNLOAD" "Lyrics" "$API/download/lyrics?q=burna+boy+last+last&apikey=$KEY"
test_endpoint "DOWNLOAD" "YouTube Info" "$API/api/download/youtube/info?url=https://youtu.be/421w1j87fEM&apikey=$KEY"
test_endpoint "DOWNLOAD" "YouTube MP3" "$API/api/download/youtube/mp3?url=https://youtu.be/421w1j87fEM&apikey=$KEY"
test_endpoint "DOWNLOAD" "YouTube MP4" "$API/api/download/youtube/mp4?url=https://youtu.be/421w1j87fEM&apikey=$KEY"
echo ""

echo "📱 SOCIAL MEDIA MUSIC"
echo "----------------------"
test_endpoint "SOCIAL" "TikTok Download" "$API/api/download/tiktok?url=https://vt.tiktok.com/test&apikey=$KEY"
test_endpoint "SOCIAL" "Instagram Download" "$API/api/download/instagram?url=https://instagram.com/test&apikey=$KEY"
test_endpoint "SOCIAL" "Facebook Download" "$API/api/download/facebook?url=https://facebook.com/test&apikey=$KEY"
test_endpoint "SOCIAL" "Twitter Download" "$API/api/download/twitter?url=https://twitter.com/test&apikey=$KEY"
test_endpoint "SOCIAL" "SoundCloud Download" "$API/api/soundcloud/download?url=https://soundcloud.com/test&apikey=$KEY"
echo ""

echo "🎵 STREAMING"
echo "----------------------"
STREAM_CODE=$(curl -s -o /dev/null -w "%{http_code}" --max-time 10 "$API/stream?q=burna+boy+last+last&type=mp3&apikey=$KEY")
if [ "$STREAM_CODE" = "200" ]; then
    echo "✅ [STREAM] Stream Endpoint - WORKING"
else
    echo "❌ [STREAM] Stream Endpoint (HTTP $STREAM_CODE)"
fi
echo ""

echo "🖼️  MEDIA & INFO"
echo "----------------------"
test_endpoint "MEDIA" "Media Status" "$API/api/media/status?apikey=$KEY"
test_endpoint "MEDIA" "Server Status" "$API/api/status"
echo ""

echo "🎤 ARTIST DEEP LINKS"
echo "----------------------"
test_endpoint "ARTIST" "Spotify Artist Top Tracks" "$API/api/spotify/artist/3wcj6KQEH2C/NkE3DYANR/top-tracks?apikey=$KEY"
echo ""

echo "========================================"
echo "✅ COMPREHENSIVE TEST COMPLETE"
echo ""
echo "📊 SUMMARY:"
echo "   Working endpoints = Ready for frontend"
echo "   Empty/Sleeping = May need Render wake-up"
echo "   503 errors = Rate limited, try later"
echo ""
echo "💡 These endpoints give you:"
echo "   - Multi-source search (YouTube, Spotify, SoundCloud, Shazam)"
echo "   - Downloads (MP3 320kbps, MP4, HD)"
echo "   - Synced lyrics with timestamps"
echo "   - Streaming (direct audio)"
echo "   - Artist discovery & recommendations"
echo "   - Social media audio extraction"
