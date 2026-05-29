import { useState, useEffect } from 'react';
import { Search, Globe, Music, TrendingUp, Play, ChevronRight, Heart } from 'lucide-react';
import { getCountries, getGenres, getStats, getTrending, searchAll } from '../services/api';

function HomePage() {
  const [countries, setCountries] = useState([]);
  const [genres, setGenres] = useState([]);
  const [stats, setStats] = useState(null);
  const [trending, setTrending] = useState([]);
  const [searchQuery, setSearchQuery] = useState('');
  const [searchResults, setSearchResults] = useState(null);
  const [loading, setLoading] = useState(false);

  useEffect(() => {
    loadData();
  }, []);

  async function loadData() {
    try {
      const [countriesData, genresData, statsData, trendingData] = await Promise.all([
        getCountries(),
        getGenres(),
        getStats(),
        getTrending()
      ]);
      
      // Filter out duplicates and template
      const unique = countriesData.filter((c, i, arr) => 
        c.totalArtists > 0 && arr.findIndex(x => x.code === c.code) === i
      );
      
      setCountries(unique);
      setGenres(genresData.genres || []);
      setStats(statsData);
      setTrending(trendingData.local?.slice(0, 12) || []);
    } catch (e) {
      console.error('Failed to load data:', e);
    }
  }

  async function handleSearch(e) {
    e.preventDefault();
    if (!searchQuery.trim()) return;
    setLoading(true);
    try {
      const results = await searchAll(searchQuery);
      setSearchResults(results);
    } catch (e) {}
    setLoading(false);
  }

  const totalArtists = stats?.totalArtists || 1703;
  const totalSongs = stats?.totalSongs || 8398;
  const totalCountries = stats?.totalCountries || 31;

  return (
    <div style={{ maxWidth: '1400px', margin: '0 auto', padding: '0 32px 120px' }}>
      
      {/* Hero */}
      <header style={{ padding: '80px 0 48px', textAlign: 'center' }}>
        <h1 style={{ 
          fontSize: '56px', fontWeight: 900, letterSpacing: '-0.03em',
          lineHeight: 1.1, marginBottom: '16px'
        }}>
          Discover <span style={{ 
            background: 'linear-gradient(135deg, #a78bfa, #c084fc, #06b6d4)',
            WebkitBackgroundClip: 'text', WebkitTextFillColor: 'transparent'
          }}>Global Music</span>
        </h1>
        <p style={{ color: '#94a3b8', fontSize: '18px', maxWidth: '600px', margin: '0 auto 40px' }}>
          {totalArtists.toLocaleString()} artists • {totalSongs.toLocaleString()} songs • {totalCountries} countries
        </p>

        {/* Search */}
        <form onSubmit={handleSearch} style={{ maxWidth: '640px', margin: '0 auto' }}>
          <div style={{
            display: 'flex', background: 'rgba(255,255,255,0.04)',
            border: '1px solid rgba(255,255,255,0.08)', borderRadius: '16px',
            padding: '4px', transition: 'border-color 0.2s'
          }}>
            <input
              value={searchQuery}
              onChange={(e) => setSearchQuery(e.target.value)}
              placeholder="Search artists, songs, genres..."
              style={{
                flex: 1, padding: '16px 24px', background: 'transparent',
                border: 'none', color: '#f1f5f9', fontSize: '16px', outline: 'none'
              }}
            />
            <button type="submit" style={{
              padding: '16px 32px', background: '#7c3aed', color: '#fff',
              border: 'none', borderRadius: '14px', fontWeight: 600,
              fontSize: '15px', cursor: 'pointer', display: 'flex',
              alignItems: 'center', gap: '8px'
            }}>
              <Search size={18} /> Search
            </button>
          </div>
        </form>
      </header>

      {/* Search Results */}
      {searchResults && (
        <section style={{ marginBottom: '48px' }}>
          <h2 style={{ fontSize: '22px', fontWeight: 700, marginBottom: '16px', color: '#f1f5f9' }}>
            Results for "{searchQuery}"
          </h2>
          
          {searchResults.local?.length > 0 && (
            <div style={{ marginBottom: '24px' }}>
              <h3 style={{ color: '#a78bfa', fontSize: '14px', marginBottom: '12px' }}>📦 From Your Library</h3>
              <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fill, minmax(200px, 1fr))', gap: '8px' }}>
                {searchResults.local.slice(0, 8).map((artist, i) => (
                  <div key={i} className="glass-card" style={{ padding: '12px', cursor: 'pointer' }}>
                    <div style={{ fontWeight: 600, color: '#f1f5f9', fontSize: '14px' }}>{artist.name}</div>
                    <div style={{ color: '#64748b', fontSize: '12px' }}>{artist.flag} {artist.country}</div>
                  </div>
                ))}
              </div>
            </div>
          )}
          
          {searchResults.youtube?.length > 0 && (
            <div style={{ marginBottom: '24px' }}>
              <h3 style={{ color: '#ef4444', fontSize: '14px', marginBottom: '12px' }}>▶ YouTube</h3>
              {searchResults.youtube.slice(0, 5).map((item, i) => (
                <div key={i} className="glass-card" style={{ padding: '12px', marginBottom: '6px', display: 'flex', alignItems: 'center', gap: '12px' }}>
                  <Play size={16} color="#a78bfa" />
                  <div style={{ flex: 1 }}>
                    <div style={{ color: '#f1f5f9', fontSize: '14px', fontWeight: 500 }}>{item.title}</div>
                    <div style={{ color: '#64748b', fontSize: '12px' }}>{item.channelTitle} • {item.duration}</div>
                  </div>
                </div>
              ))}
            </div>
          )}
          
          {searchResults.spotify?.length > 0 && (
            <div style={{ marginBottom: '24px' }}>
              <h3 style={{ color: '#10b981', fontSize: '14px', marginBottom: '12px' }}>🟢 Spotify</h3>
              {searchResults.spotify.slice(0, 5).map((item, i) => (
                <div key={i} className="glass-card" style={{ padding: '12px', marginBottom: '6px', display: 'flex', alignItems: 'center', gap: '12px' }}>
                  <img src={item.albumArt} alt="" style={{ width: '40px', height: '40px', borderRadius: '6px' }} />
                  <div style={{ flex: 1 }}>
                    <div style={{ color: '#f1f5f9', fontSize: '14px', fontWeight: 500 }}>{item.title}</div>
                    <div style={{ color: '#64748b', fontSize: '12px' }}>{item.artist} • {item.duration}</div>
                  </div>
                </div>
              ))}
            </div>
          )}
        </section>
      )}

      {/* Countries Grid */}
      <section style={{ marginBottom: '48px' }}>
        <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: '20px' }}>
          <div>
            <h2 style={{ fontSize: '22px', fontWeight: 700, color: '#f1f5f9', display: 'flex', alignItems: 'center', gap: '8px' }}>
              <Globe size={22} color="#a78bfa" /> Browse by Country
            </h2>
          </div>
        </div>
        <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fill, minmax(160px, 1fr))', gap: '8px' }}>
          {countries.map((c, i) => (
            <div key={i} className="glass-card" style={{ 
              padding: '16px', cursor: 'pointer', textAlign: 'center',
              animation: `fadeUp 0.3s ease-out ${i * 0.02}s both`
            }}>
              <span style={{ fontSize: '36px', display: 'block', marginBottom: '8px' }}>{c.flag}</span>
              <div style={{ fontWeight: 600, fontSize: '13px', color: '#f1f5f9' }}>{c.name}</div>
              <div style={{ color: '#64748b', fontSize: '11px', marginTop: '2px' }}>{c.totalArtists} artists</div>
            </div>
          ))}
        </div>
      </section>

      {/* Genres */}
      <section style={{ marginBottom: '48px' }}>
        <h2 style={{ fontSize: '22px', fontWeight: 700, color: '#f1f5f9', marginBottom: '16px', display: 'flex', alignItems: 'center', gap: '8px' }}>
          <Music size={22} color="#a78bfa" /> Explore Genres
        </h2>
        <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fill, minmax(180px, 1fr))', gap: '8px' }}>
          {genres.slice(0, 16).map((g, i) => (
            <div key={i} className="glass-card" style={{ padding: '16px', cursor: 'pointer' }}>
              <span style={{ fontSize: '28px', display: 'block', marginBottom: '8px' }}>{g.icon}</span>
              <div style={{ fontWeight: 600, fontSize: '14px', color: '#f1f5f9' }}>{g.name}</div>
              <div style={{ color: '#64748b', fontSize: '11px', marginTop: '2px' }}>
                {g.countries?.slice(0, 2).join(', ')}
              </div>
            </div>
          ))}
        </div>
      </section>

      {/* Stats Bar */}
      <div style={{
        display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '12px',
        padding: '40px', background: 'rgba(124,58,237,0.05)',
        border: '1px solid rgba(124,58,237,0.1)', borderRadius: '20px',
        textAlign: 'center'
      }}>
        {[
          { value: totalArtists.toLocaleString(), label: 'Artists', icon: '🎤' },
          { value: totalSongs.toLocaleString(), label: 'Songs', icon: '🎵' },
          { value: totalCountries, label: 'Countries', icon: '🌍' },
          { value: '200+', label: 'Genres', icon: '🎸' },
        ].map((s, i) => (
          <div key={i}>
            <div style={{ fontSize: '14px', marginBottom: '4px' }}>{s.icon}</div>
            <div style={{ fontSize: '28px', fontWeight: 800, color: '#a78bfa' }}>{s.value}</div>
            <div style={{ color: '#64748b', fontSize: '13px', marginTop: '4px' }}>{s.label}</div>
          </div>
        ))}
      </div>

    </div>
  );
}

export default HomePage;
