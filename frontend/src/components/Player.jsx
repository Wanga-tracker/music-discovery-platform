import { useState, useEffect } from 'react';
import { useMusicStore } from '../store/musicStore';
import { getLyrics, getStreamUrl, getDownloadUrl } from '../services/api';

function Player() {
  const { 
    currentTrack, isPlaying, togglePlay, nextTrack, prevTrack,
    queue, queueIndex, isDownloading, downloadProgress, setDownloadProgress 
  } = useMusicStore();
  
  const [lyrics, setLyrics] = useState(null);
  const [showLyrics, setShowLyrics] = useState(false);

  useEffect(() => {
    if (currentTrack) {
      fetchLyrics();
      startDownload();
    }
  }, [currentTrack]);

  const fetchLyrics = async () => {
    try {
      const data = await getLyrics(currentTrack.title || currentTrack.artist);
      if (data?.syncedLyrics) setLyrics(data);
    } catch (err) {
      setLyrics(null);
    }
  };

  const startDownload = async () => {
    setDownloadProgress(0);
    // Simulate download progress
    const interval = setInterval(() => {
      setDownloadProgress(prev => {
        if (prev >= 100) {
          clearInterval(interval);
          return 100;
        }
        return prev + 10;
      });
    }, 500);
  };

  const nextSong = queue[queueIndex + 1];

  return (
    <div className="player-bar">
      {/* Download Progress Bar */}
      {isDownloading && (
        <div className="download-progress" style={{ marginBottom: '12px' }}>
          <div className="download-progress-fill" style={{ width: `${downloadProgress}%` }} />
        </div>
      )}

      <div style={{ display: 'flex', alignItems: 'center', gap: '24px' }}>
        {/* Now Playing Info */}
        <div style={{ flex: 1 }}>
          <div style={{ color: '#e2e8f0', fontWeight: 600, fontSize: '14px' }}>
            🎵 {currentTrack?.title || currentTrack?.artist || 'Unknown'}
          </div>
          {nextSong && (
            <div style={{ color: '#94a3b8', fontSize: '12px' }}>
              Next: {nextSong.title || nextSong.artist}
            </div>
          )}
        </div>

        {/* Controls */}
        <div style={{ display: 'flex', alignItems: 'center', gap: '16px' }}>
          <button onClick={prevTrack} style={controlBtnStyle}>⏮</button>
          <button onClick={togglePlay} style={{ ...controlBtnStyle, fontSize: '24px' }}>
            {isPlaying ? '⏸' : '▶'}
          </button>
          <button onClick={nextTrack} style={controlBtnStyle}>⏭</button>
        </div>

        {/* Actions */}
        <div style={{ display: 'flex', gap: '12px' }}>
          <button onClick={() => setShowLyrics(!showLyrics)} style={actionBtnStyle}>
            📝 Lyrics
          </button>
          <button style={actionBtnStyle}>⬇️ Download</button>
          <button style={actionBtnStyle}>↗️ Share</button>
        </div>
      </div>

      {/* Lyrics Overlay */}
      {showLyrics && lyrics && (
        <div style={{
          position: 'absolute', bottom: '100%', left: 0, right: 0,
          background: 'rgba(15, 15, 26, 0.98)', padding: '24px',
          maxHeight: '300px', overflow: 'auto', borderTop: '1px solid rgba(124,58,237,0.3)'
        }}>
          <div style={{ color: '#a78bfa', fontWeight: 600, marginBottom: '12px' }}>
            {lyrics.title} - {lyrics.author}
          </div>
          <pre style={{ color: '#94a3b8', fontSize: '13px', lineHeight: '1.8', whiteSpace: 'pre-wrap' }}>
            {lyrics.lyrics?.substring(0, 500)}...
          </pre>
        </div>
      )}
    </div>
  );
}

const controlBtnStyle = {
  background: 'none', border: 'none', color: '#e2e8f0',
  fontSize: '20px', cursor: 'pointer', padding: '8px'
};

const actionBtnStyle = {
  padding: '8px 16px', background: 'rgba(255,255,255,0.05)',
  border: '1px solid rgba(255,255,255,0.1)', borderRadius: '10px',
  color: '#94a3b8', fontSize: '12px', cursor: 'pointer'
};

export default Player;
