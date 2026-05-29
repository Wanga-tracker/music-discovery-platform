#!/bin/bash

API="https://apis.megan.qzz.io"
KEY="megan_admin_master"

echo "🎵 TESTING ALL MEGAN API MUSIC ENDPOINTS"
echo "========================================"
echo ""

# Helper function
test_endpoint() {
    local name="$1"
    local url="$2"
    local response=$(curl -s -o /dev/null -w "%{http_code}" --max-time 10 "$url")
    if [ "$response" = "200" ]; then
        echo "✅ $name (HTTP 200)"
    else
        echo "❌ $name (HTTP $response)"
    fi
}

# Music Search
test_endpoint "Music Search" "$API/api/music/search?q=drake&apikey=$KEY"
test_endpoint "Music Trending" "$API/api/music/trending?apikey=$KEY"
test_endpoint "Artist Search" "$API/api/music/artist?q=burna+boy&apikey=$KEY"
test_endpoint "YouTube Search" "$API/api/search/youtube?q=afrobeats&apikey=$KEY"
test_endpoint "YouTube Trending" "$API/api/youtube/trending?apikey=$KEY"
test_endpoint "General Search" "$API/api/search?q=test&apikey=$KEY"

# Spotify
test_endpoint "Spotify Search" "$API/api/spotify/search?q=rema&type=track&apikey=$KEY"
test_endpoint "Spotify Track Info" "$API/api/spotify/track/4iV5W9uYEdYUVa79Axb7Rh?apikey=$KEY"

# SoundCloud
test_endpoint "SoundCloud Search" "$API/api/soundcloud/search?q=afrobeats&limit=3&apikey=$KEY"

# Shazam
test_endpoint "Shazam Search" "$API/api/shazam/search?q=calm+down&apikey=$KEY"

# Download/Stream
test_endpoint "Download MP3 Info" "$API/download/audio?q=burna+boy+last+last&apikey=$KEY"
test_endpoint "Stream Endpoint" "$API/stream?q=test&type=mp3&apikey=$KEY"

# Lyrics
test_endpoint "Lyrics" "$API/download/lyrics?q=burna+boy+last+last&apikey=$KEY"

# YouTube download info
test_endpoint "YouTube Info" "$API/api/download/youtube/info?url=https://youtu.be/421w1j87fEM&apikey=$KEY"

echo ""
echo "========================================"
echo "Test complete. All working endpoints can be integrated."
