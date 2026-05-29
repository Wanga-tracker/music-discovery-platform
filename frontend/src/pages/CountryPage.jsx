import { useState, useEffect } from 'react';
import { useParams, useNavigate } from 'react-router-dom';

function CountryPage() {
  const { code } = useParams();
  const [countryData, setCountryData] = useState(null);
  const [activeTab, setActiveTab] = useState('secular');
  const navigate = useNavigate();

  useEffect(() => {
    // Map country codes to their data files
    const countryMap = {
      'KE': 'kenya', 'NG': 'nigeria', 'TZ': 'tanzania', 'ZA': 'south_africa',
      'UG': 'uganda', 'GH': 'ghana', 'ET': 'ethiopia', 'CD': 'drc',
      'RW': 'rwanda', 'BI': 'burundi', 'CN': 'china', 'IN': 'india',
      'JP': 'japan', 'KR': 'korea', 'BR': 'brazil', 'US': 'usa',
      'GB': 'uk', 'DE': 'germany', 'FR': 'france', 'IT': 'italy',
      'MX': 'mexico', 'AR': 'argentina', 'CO': 'colombia', 'SA': 'saudi_arabia',
      'EG': 'egypt', 'TR': 'turkey', 'AU': 'australia', 'CM': 'cameroon',
      'SN': 'senegal', 'ML': 'mali', 'CI': 'ivory_coast'
    };

    const countryKey = countryMap[code];
    if (countryKey) {
      // In production, load from actual JSON file or API
      setCountryData({
        flag: getFlag(code),
        name: getCountryName(code),
        artists: getSampleArtists(code),
      });
    }
  }, [code]);

  const getFlag = (code) => {
    const flags = { KE: '🇰🇪', NG: '🇳🇬', TZ: '🇹🇿', ZA: '🇿🇦', GH: '🇬🇭', ET: '🇪🇹', CD: '🇨🇩' };
    return flags[code] || '🌍';
  };

  const getCountryName = (code) => {
    const names = { KE: 'Kenya', NG: 'Nigeria', TZ: 'Tanzania', ZA: 'South Africa', GH: 'Ghana', ET: 'Ethiopia', CD: 'DR Congo' };
    return names[code] || code;
  };

  const getSampleArtists = (code) => {
    return [
      { name: 'Artist 1', songs: 5, subscribers: '1.2M', image: 'https://via.placeholder.com/150' },
      { name: 'Artist 2', songs: 5, subscribers: '800K', image: 'https://via.placeholder.com/150' },
      { name: 'Artist 3', songs: 5, subscribers: '2.1M', image: 'https://via.placeholder.com/150' },
    ];
  };

  if (!countryData) return <div style={{ padding: '40px', color: '#fff' }}>Loading...</div>;

  return (
    <div style={{ padding: '24px' }}>
      <div style={{ display: 'flex', alignItems: 'center', gap: '16px', marginBottom: '32px' }}>
        <span style={{ fontSize: '64px' }}>{countryData.flag}</span>
        <div>
          <h1 style={{ fontSize: '36px', fontWeight: 800, color: '#e2e8f0' }}>{countryData.name}</h1>
          <p style={{ color: '#94a3b8' }}>1700+ artists across 31 countries</p>
        </div>
      </div>

      {/* Tabs */}
      <div style={{ display: 'flex', gap: '12px', marginBottom: '24px' }}>
        {['secular', 'gospel', 'traditional'].map(tab => (
          <button
            key={tab}
            onClick={() => setActiveTab(tab)}
            style={{
              padding: '10px 24px',
              background: activeTab === tab ? 'linear-gradient(135deg, #7c3aed, #a78bfa)' : 'rgba(255,255,255,0.05)',
              border: 'none',
              borderRadius: '12px',
              color: '#fff',
              fontWeight: 600,
              cursor: 'pointer',
              textTransform: 'capitalize',
            }}>
            {tab}
          </button>
        ))}
      </div>

      {/* Artists Grid */}
      <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fill, minmax(200px, 1fr))', gap: '16px' }}>
        {countryData.artists.map((artist, i) => (
          <div key={i} className="glass-card" style={{ padding: '16px', cursor: 'pointer' }}
            onClick={() => navigate(`/artist/${artist.name.toLowerCase().replace(/\s/g, '-')}`)}>
            <img src={artist.image} alt={artist.name} style={{ width: '100%', aspectRatio: '1', objectFit: 'cover', borderRadius: '12px', marginBottom: '12px' }} />
            <h3 style={{ color: '#e2e8f0', fontSize: '16px' }}>{artist.name}</h3>
            <p style={{ color: '#94a3b8', fontSize: '12px' }}>
              {artist.subscribers} subs • {artist.songs} songs
            </p>
          </div>
        ))}
      </div>
    </div>
  );
}

export default CountryPage;
