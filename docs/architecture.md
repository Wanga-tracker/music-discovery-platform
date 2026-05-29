# 🎵 Global Music Platform - Architecture

## Data Sources
1. **Local JSON** (31 countries, 1703 artists, 8398 songs)
   - Artist profiles, top songs, images
   - Categories (200+ genres)
   - Collaborations & similar artists
   
2. **Megan APIs** (Real-time)
   - `/api/search` - Fresh search across all sources
   - `/api/spotify/search` - Album art, preview URLs
   - `/download/audio` - 320kbps MP3 downloads
   - `/download/lyrics` - Synced lyrics with timestamps
   - `/stream` - Direct audio streaming
   - `/api/download/youtube/info` - Thumbnails, metadata

## User Experience Flow

### Homepage
- 31 country flags grid
- "Trending Now" from local data
- "Discover by Genre" - 200+ categories
- "Top Collaborations" section

### Country Page (e.g., 🇳🇬 Nigeria)
- 85 artists displayed with images
- Filter: Secular | Gospel | Islamic | Traditional
- Sort: Popular | New | Genre
- "Regional Neighbors" (🇬🇭 Ghana, 🇨🇲 Cameroon)

### Artist Page (e.g., Burna Boy)
- Profile image, bio, subscriber count
- Top 5 songs with thumbnails & durations
- "Similar Artists" row
- "Featured On" row
- "Genre Tags" clickable

### Player (Bottom Bar)
- Current song with synced lyrics
- Auto-play queue (3 upcoming)
- Download button (background download)
- "More Like This" button
- Genre radio mode (infinite)

## Infinite Discovery Engine
1. User plays a song
2. Queue auto-fills:
   - Rest of artist's top songs
   - Similar artist's top songs
   - Genre-matching songs
   - Cross-country collabs
3. Background downloads next 3 songs
4. User can branch at any point
5. Never reaches dead end
