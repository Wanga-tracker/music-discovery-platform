import json
import os
import glob

RAW_DIR = "data/raw"
OUTPUT_DIR = "data/countries"

# Country configurations
COUNTRIES = {
    "Kenya": {"flag": "🇰🇪", "code": "KE", "continent": "Africa", "languages": ["Swahili", "English"]},
    "Nigeria": {"flag": "🇳🇬", "code": "NG", "continent": "Africa", "languages": ["English", "Yoruba", "Igbo", "Hausa"]},
    "Tanzania": {"flag": "🇹🇿", "code": "TZ", "continent": "Africa", "languages": ["Swahili", "English"]},
    "South Africa": {"flag": "🇿🇦", "code": "ZA", "continent": "Africa", "languages": ["Zulu", "Xhosa", "Afrikaans", "English"]},
    "India": {"flag": "🇮🇳", "code": "IN", "continent": "Asia", "languages": ["Hindi", "Tamil", "Telugu", "Punjabi", "English"]},
    "Brazil": {"flag": "🇧🇷", "code": "BR", "continent": "South America", "languages": ["Portuguese"]},
}

def process_country(country_name, info):
    safe_name = country_name.replace(" ", "_")
    raw_country_dir = f"{RAW_DIR}/{safe_name}"
    
    if not os.path.exists(raw_country_dir):
        print(f"  ⚠️ {country_name}: No data directory found")
        return None
    
    secular_artists = []
    gospel_artists = []
    
    print(f"\n🌍 Processing: {country_name}")
    
    for filepath in sorted(glob.glob(f"{raw_country_dir}/*.json")):
        filename = os.path.basename(filepath)
        
        if filename.startswith("secular_"):
            category = "secular"
            artist_name = filename.replace("secular_", "").replace(".json", "").replace("_", " ")
        elif filename.startswith("gospel_"):
            category = "gospel"
            artist_name = filename.replace("gospel_", "").replace(".json", "").replace("_", " ")
        else:
            continue
        
        try:
            with open(filepath, 'r', encoding='utf-8') as f:
                data = json.load(f)
            
            channel_info = {}
            songs = []
            
            if isinstance(data, dict) and 'data' in data:
                for item in data['data']:
                    if item.get('type') == 'channel' and not channel_info:
                        channel_info = {
                            'id': item.get('id', ''),
                            'name': item.get('name', ''),
                            'image': item.get('image', ''),
                            'subscribers': item.get('subCount', 0),
                            'verified': item.get('verified', False)
                        }
                    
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
                
        except Exception as e:
            pass  # Skip failed files
    
    # Build country JSON
    country_data = {
        "country": country_name,
        "flag": info["flag"],
        "code": info["code"],
        "continent": info["continent"],
        "languages": info["languages"],
        "collected_at": "2026-05-24",
        "categories": {
            "secular": {
                "count": len(secular_artists),
                "artists": secular_artists
            },
            "gospel": {
                "count": len(gospel_artists),
                "artists": gospel_artists
            }
        }
    }
    
    # Save
    output_file = f"{OUTPUT_DIR}/{safe_name}.json"
    with open(output_file, 'w', encoding='utf-8') as f:
        json.dump(country_data, f, indent=2, ensure_ascii=False)
    
    print(f"  ✅ Secular: {len(secular_artists)}, Gospel: {len(gospel_artists)}")
    print(f"  📁 Saved: {output_file}")
    
    return country_data

# Process all countries
total_artists = 0
total_songs = 0

for country_name, info in COUNTRIES.items():
    result = process_country(country_name, info)
    if result:
        secular = result["categories"]["secular"]["count"]
        gospel = result["categories"]["gospel"]["count"]
        total_artists += secular + gospel
        for cat in ["secular", "gospel"]:
            for artist in result["categories"][cat]["artists"]:
                total_songs += artist["songCount"]

print("\n" + "=" * 50)
print(f"🎉 TOTAL: {total_artists} artists, {total_songs} songs across 6 countries!")
print(f"📁 All data saved to {OUTPUT_DIR}/")
print("=" * 50)
