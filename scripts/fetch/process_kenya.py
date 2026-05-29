import json
import os
import glob

RAW_DIR = "data/raw/kenya"
OUTPUT_FILE = "data/countries/kenya.json"

secular_artists = []
gospel_artists = []

print("📊 Processing Kenya data...")
print("=" * 40)

# Process all raw files
for filepath in sorted(glob.glob(f"{RAW_DIR}/*.json")):
    filename = os.path.basename(filepath)
    
    # Determine category from filename
    if filename.startswith("secular_"):
        category = "secular"
        artist_name = filename.replace("secular_", "").replace(".json", "").replace("_", " ")
    elif filename.startswith("gospel_"):
        category = "gospel"
        artist_name = filename.replace("gospel_", "").replace(".json", "").replace("_", " ")
    else:
        continue
    
    try:
        with open(filepath, 'r') as f:
            data = json.load(f)
        
        # Extract channel info
        channel_info = {}
        songs = []
        
        if isinstance(data, dict) and 'data' in data:
            for item in data['data']:
                # Get channel info
                if item.get('type') == 'channel' and not channel_info:
                    channel_info = {
                        'id': item.get('id', ''),
                        'name': item.get('name', ''),
                        'image': item.get('image', ''),
                        'subscribers': item.get('subCount', 0),
                        'verified': item.get('verified', False)
                    }
                
                # Get top songs (videos only, skip mixes/playlists if possible)
                if item.get('type') == 'video' and len(songs) < 5:
                    songs.append({
                        'videoId': item.get('videoId', ''),
                        'title': item.get('title', ''),
                        'views': item.get('views', 0),
                        'duration': item.get('timestamp', ''),
                        'thumbnail': item.get('thumbnail', '')
                    })
        
        artist_data = {
            'name': artist_name,
            'channel': channel_info,
            'topSongs': songs,
            'songCount': len(songs)
        }
        
        if category == "secular":
            secular_artists.append(artist_data)
        else:
            gospel_artists.append(artist_data)
            
        print(f"  ✅ {artist_name}: {len(songs)} songs")
        
    except Exception as e:
        print(f"  ❌ {artist_name}: {str(e)[:50]}")

# Build final JSON
kenya_data = {
    "country": "Kenya",
    "flag": "🇰🇪",
    "code": "KE",
    "continent": "Africa",
    "languages": ["Swahili", "English", "Sheng"],
    "collected_at": "2026-05-24",
    "categories": {
        "secular": {
            "count": len(secular_artists),
            "genres": ["Afro-pop", "Genge", "Hip Hop", "RnB", "Kapuka", "Benga"],
            "artists": secular_artists
        },
        "gospel": {
            "count": len(gospel_artists),
            "genres": ["Gospel", "Worship", "Praise", "Contemporary Gospel"],
            "artists": gospel_artists
        }
    }
}

# Save
with open(OUTPUT_FILE, 'w', encoding='utf-8') as f:
    json.dump(kenya_data, f, indent=2, ensure_ascii=False)

print("\n" + "=" * 40)
print(f"✅ Done!")
print(f"   Secular artists: {len(secular_artists)}")
print(f"   Gospel artists: {len(gospel_artists)}")
print(f"   Total songs: {sum(a['songCount'] for a in secular_artists + gospel_artists)}")
print(f"   Saved to: {OUTPUT_FILE}")
