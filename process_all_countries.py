import json, os, glob

countries = {
    "kenya": {"flag": "🇰🇪", "code": "KE", "continent": "Africa"},
    "nigeria": {"flag": "🇳🇬", "code": "NG", "continent": "Africa"},
    "tanzania": {"flag": "🇹🇿", "code": "TZ", "continent": "Africa"},
    "south_africa": {"flag": "🇿🇦", "code": "ZA", "continent": "Africa"},
    "uganda": {"flag": "🇺🇬", "code": "UG", "continent": "Africa"},
    "rwanda": {"flag": "🇷🇼", "code": "RW", "continent": "Africa"},
    "burundi": {"flag": "🇧🇮", "code": "BI", "continent": "Africa"},
    "ethiopia": {"flag": "🇪🇹", "code": "ET", "continent": "Africa"},
    "drc": {"flag": "🇨🇩", "code": "CD", "continent": "Africa"},
    "ghana": {"flag": "🇬🇭", "code": "GH", "continent": "Africa"},
    "mali": {"flag": "🇲🇱", "code": "ML", "continent": "Africa"},
    "senegal": {"flag": "🇸🇳", "code": "SN", "continent": "Africa"},
    "ivory_coast": {"flag": "🇨🇮", "code": "CI", "continent": "Africa"},
    "cameroon": {"flag": "🇨🇲", "code": "CM", "continent": "Africa"},
    "egypt": {"flag": "🇪🇬", "code": "EG", "continent": "Africa"},
    "china": {"flag": "🇨🇳", "code": "CN", "continent": "Asia"},
    "india": {"flag": "🇮🇳", "code": "IN", "continent": "Asia"},
    "japan": {"flag": "🇯🇵", "code": "JP", "continent": "Asia"},
    "korea": {"flag": "🇰🇷", "code": "KR", "continent": "Asia"},
    "saudi_arabia": {"flag": "🇸🇦", "code": "SA", "continent": "Asia"},
    "turkey": {"flag": "🇹🇷", "code": "TR", "continent": "Asia"},
    "uk": {"flag": "🇬🇧", "code": "GB", "continent": "Europe"},
    "germany": {"flag": "🇩🇪", "code": "DE", "continent": "Europe"},
    "france": {"flag": "🇫🇷", "code": "FR", "continent": "Europe"},
    "italy": {"flag": "🇮🇹", "code": "IT", "continent": "Europe"},
    "usa": {"flag": "🇺🇸", "code": "US", "continent": "North America"},
    "mexico": {"flag": "🇲🇽", "code": "MX", "continent": "North America"},
    "brazil": {"flag": "🇧🇷", "code": "BR", "continent": "South America"},
    "argentina": {"flag": "🇦🇷", "code": "AR", "continent": "South America"},
    "colombia": {"flag": "🇨🇴", "code": "CO", "continent": "South America"},
    "australia": {"flag": "🇦🇺", "code": "AU", "continent": "Oceania"},
}

total_artists = 0
total_songs = 0
processed = 0

for country_key, info in countries.items():
    raw_dir = "data/raw/" + country_key
    output_file = "data/countries/" + country_key + ".json"
    
    if not os.path.exists(raw_dir):
        continue
    
    secular = []
    gospel = []
    
    country_title = country_key.replace("_", " ").title()
    if country_key == "drc": country_title = "DR Congo"
    if country_key == "uk": country_title = "United Kingdom"
    if country_key == "usa": country_title = "United States"
    if country_key == "korea": country_title = "South Korea"
    if country_key == "ivory_coast": country_title = "Ivory Coast"
    
    for filepath in sorted(glob.glob(raw_dir + "/*.json")):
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
            with open(filepath, "r", encoding="utf-8") as f:
                data = json.load(f)
            
            channel_info = {}
            songs = []
            
            if isinstance(data, dict) and "data" in data:
                for item in data["data"]:
                    if item.get("type") == "channel" and not channel_info:
                        channel_info = {
                            "id": item.get("id", ""),
                            "name": item.get("name", ""),
                            "image": item.get("image", ""),
                            "subscribers": item.get("subCount", 0),
                            "verified": item.get("verified", False)
                        }
                    if item.get("type") == "video" and len(songs) < 5:
                        songs.append({
                            "videoId": item.get("videoId", ""),
                            "title": item.get("title", ""),
                            "views": item.get("views", 0),
                            "duration": item.get("timestamp", ""),
                            "thumbnail": item.get("thumbnail", "")
                        })
            
            artist_data = {
                "name": artist_name,
                "channel": channel_info,
                "topSongs": songs,
                "songCount": len(songs)
            }
            
            if category == "secular":
                secular.append(artist_data)
            else:
                gospel.append(artist_data)
        except:
            pass
    
    country_data = {
        "country": country_title,
        "flag": info["flag"],
        "code": info["code"],
        "continent": info["continent"],
        "categories": {
            "secular": {"count": len(secular), "artists": secular},
            "gospel": {"count": len(gospel), "artists": gospel}
        }
    }
    
    with open(output_file, "w", encoding="utf-8") as f:
        json.dump(country_data, f, indent=2, ensure_ascii=False)
    
    country_total = len(secular) + len(gospel)
    country_songs = sum(a["songCount"] for a in secular + gospel)
    total_artists += country_total
    total_songs += country_songs
    processed += 1
    
    print(info["flag"] + " " + country_title + ": " + str(len(secular)) + "+" + str(len(gospel)) + "=" + str(country_total) + " artists, " + str(country_songs) + " songs")

print("\n" + "="*60)
print("🎉 GRAND TOTAL: " + str(total_artists) + " artists, " + str(total_songs) + " songs")
print("🌍 " + str(processed) + " countries processed!")
print("📁 All saved to data/countries/")
