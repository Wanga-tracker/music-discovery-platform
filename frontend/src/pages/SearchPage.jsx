import { useState } from 'react';
import { universalSearch } from '../services/api';
import { useMusicStore } from '../store/musicStore';

function SearchPage() {
  const [query, setQuery] = useState('');
  const [results, setResults] = useState(null);
  const [loading, setLoading] = useState(false);
  const { setTrack } = useMusicStore();

  const handleSearch = async (e) => {
    e.preventDefault();
    if (!query.trim()) return;
    
    setLoading(true);
    const data = await universalSearch(query);
    setResults(data);
    setLoading(false);
  };

  return (
    <div style={{ padding: '24px' }}>
      {/* Search Bar */}
      <form onSubmit={handleSearch} style={{ marginBottom: '32px' }}>
        <div style={{
          display: 'flex', gap: '12px', background: 'rgba(255,255,255,0.05)',
          borderRadius: '16px', padding: '4px', border: '1px solid rgba(124,58,237,0.2)'
        }}>
          <input
            type="text"
            value={query}
            onChange={(e) => setQuery(e.target.value)}
            placeholder="🔍 Search across YouTube, Spotify & SoundCloud..."
            style={{
              flex: 1, padding: '16px 20px', background: 'transparent',
              border: 'none', color: '#e2e8f0', fontSize: '16px', outline: 'none'
            }}
          />
          <button type="submit" style={{
            padding: '16px 32px', background: 'linear-gradient(135deg, #7c3aed, #a78bfa)',
            border: 'none', borderRadius: '14px', color: '#fff', fontWeight: 600, cursor: 'pointer'
          }}>Search</button>
        </div>
      </form>

      {/* Results */}
      {loading && <div style={{ color: '#a78bfa', textAlign: 'center', padding: '40px' }}>🔍 Searching across all sources...</div>}

      {results && (
        <div>
          {results.youtube?.length > 0 && (
            <div style={{ marginBottom: '32px' }}>
              <h2 style={{ color: '#e2e8f0', marginBottom: '16px' }}>🎥 YouTube Results</h2>
              <div style={{ display: 'flex', flexDirection: 'column', gap: '8px' }}>
                {results.youtube.map((item, i) => (
                  <div key={i} className="glass-card" onClick={() => setTrack({ videoId: item.id, title: item.title })}
                    style={{ display: 'flex', gap: '12px', padding: '12px', cursor: 'pointer' }}>
                    <div style={{ width: '48px', height: '48px', background: 'rgba(255,255,255,0.1)', borderRadius: '8px', display: 'flex', alignItems: 'center', justifyContent: 'center' }}>▶</div>
                    <div>
                      <div style={{ color: '#e2e8f0', fontWeight: 500 }}>{item.title}</div>
                      <div style={{ color: '#94a3b8', fontSize: '12px' }}>{item.channelTitle} • {item.duration}</div>
                    </div>
                  </div>
                ))}
              </div>
            </div>
          )}

          {results.spotify?.length > 0 && (
            <div style={{ marginBottom: '32px' }}>
              <h2 style={{ color: '#e2e8f0', marginBottom: '16px' }}>🟢 Spotify Results</h2>
              <div style={{ display: 'flex', flexDirection: 'column', gap: '8px' }}>
                {results.spotify.map((item, i) => (
                  <div key={i} className="glass-card" style={{ display: 'flex', gap: '12px', padding: '12px' }}>
                    <img src={item.albumArt} alt="" style={{ width: '48px', height: '48px', borderRadius: '8px' }} />
                    <div>
                      <div style={{ color: '#e2e8f0', fontWeight: 500 }}>{item.title}</div>
                      <div style={{ color: '#94a3b8', fontSize: '12px' }}>{item.artist} • {item.duration}</div>
                    </div>
                  </div>
                ))}
              </div>
            </div>
          )}
        </div>
      )}
    </div>
  );
}

export default SearchPage;
