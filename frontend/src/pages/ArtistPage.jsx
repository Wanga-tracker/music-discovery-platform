import { useState, useEffect } from 'react';
import { useParams } from 'react-router-dom';
import { useMusicStore } from '../store/musicStore';
import { getArtistSongs, getLyrics } from '../services/api';

function ArtistPage() {
  const { id } = useParams();
  const [artist, setArtist] = useState(null);
  const [songs, setSongs] = useState([]);
  const [lyrics, setLyrics] = useState(null);
  const { setQueue, setTrack } = useMusicStore();

  useEffect(() => {
    loadArtistData();
  }, [id]);

  const loadArtistData = async () => {
    // Try API first, fall back to sample data
    try {
      const data = await getArtistSongs(id);
      if (data?.songs) {
        setSongs(data.songs);
        setArtist({ name: data.artist, image: 'https://via.placeholder.com/200' });
      }
    } catch {
      setArtist({ name: id, image: 'https://via.placeholder.com/200', subscribers: '1M' });
      setSongs([
        { videoId: '421w1j87fEM', title: 'Song 1', views: '10M', duration: '3:45' },
        { videoId: '421w1j87fEM', title: 'Song 2', views: '8M', duration: '4:12' },
        { videoId: '421w1j87fEM', title: 'Song 3', views: '5M', duration: '3:28' },
        { videoId: '421w1j87fEM', title: 'Song 4', views: '3M', duration: '2:55' },
        { videoId: '421w1j87fEM', title: 'Song 5', views: '1M', duration: '4:01' },
      ]);
    }
  };

  const handlePlayAll = () => {
    setQueue(songs, 0);
  };

  const handlePlaySong = (index) => {
    setQueue(songs, index);
  };

  if (!artist) return <div style={{ padding: '40px', color: '#fff' }}>Loading...</div>;

  return (
    <div style={{ padding: '24px' }}>
      {/* Artist Header */}
      <div style={{ display: 'flex', gap: '24px', marginBottom: '32px' }}>
        <img src={artist.image} alt={artist.name} style={{ width: '200px', height: '200px', borderRadius: '16px', objectFit: 'cover' }} />
        <div>
          <h1 style={{ fontSize: '36px', fontWeight: 800, color: '#e2e8f0' }}>{artist.name}</h1>
          <p style={{ color: '#94a3b8', fontSize: '16px' }}>{artist.subscribers} subscribers • {songs.length} top songs</p>
          <button onClick={handlePlayAll} style={{
            marginTop: '16px', padding: '14px 32px',
            background: 'linear-gradient(135deg, #7c3aed, #a78bfa)',
            border: 'none', borderRadius: '14px', color: '#fff',
            fontSize: '16px', fontWeight: 600, cursor: 'pointer',
          }}>▶ Play All</button>
        </div>
      </div>

      {/* Songs List */}
      <h2 style={{ color: '#e2e8f0', marginBottom: '16px' }}>Top Songs</h2>
      <div style={{ display: 'flex', flexDirection: 'column', gap: '8px' }}>
        {songs.map((song, i) => (
          <div key={i} className="glass-card" onClick={() => handlePlaySong(i)}
            style={{ display: 'flex', alignItems: 'center', gap: '16px', padding: '12px 16px', cursor: 'pointer' }}>
            <span style={{ color: '#94a3b8', width: '24px' }}>#{i + 1}</span>
            <div style={{ flex: 1 }}>
              <div style={{ color: '#e2e8f0', fontWeight: 500 }}>{song.title}</div>
              <div style={{ color: '#94a3b8', fontSize: '12px' }}>{song.views} views • {song.duration}</div>
            </div>
            <button style={{ background: 'none', border: 'none', color: '#7c3aed', fontSize: '20px', cursor: 'pointer' }}>▶</button>
          </div>
        ))}
      </div>
    </div>
  );
}

export default ArtistPage;
