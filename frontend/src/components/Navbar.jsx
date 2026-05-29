import { Search, Home, Globe, Music, Heart } from 'lucide-react';

function Navbar() {
  return (
    <nav style={{
      position: 'sticky', top: 0, zIndex: 100,
      background: 'rgba(8, 8, 15, 0.85)',
      backdropFilter: 'blur(20px) saturate(180%)',
      borderBottom: '1px solid rgba(255,255,255,0.05)',
      padding: '0 32px',
      height: '64px',
      display: 'flex',
      alignItems: 'center',
      justifyContent: 'space-between',
    }}>
      {/* Logo */}
      <div style={{ display: 'flex', alignItems: 'center', gap: '40px' }}>
        <h1 style={{
          fontSize: '20px', fontWeight: 800, letterSpacing: '-0.02em',
          background: 'linear-gradient(135deg, #a78bfa, #c084fc)',
          WebkitBackgroundClip: 'text', WebkitTextFillColor: 'transparent',
          cursor: 'pointer', margin: 0
        }}>
          🎵 MegaMusic
        </h1>
        
        {/* Nav Links */}
        <div style={{ display: 'flex', gap: '4px' }}>
          {[
            { icon: <Home size={16} />, label: 'Home' },
            { icon: <Globe size={16} />, label: 'Countries' },
            { icon: <Music size={16} />, label: 'Genres' },
            { icon: <Heart size={16} />, label: 'Spiritual' },
          ].map((item, i) => (
            <button key={i} style={{
              padding: '8px 16px', background: 'transparent', border: 'none',
              color: '#94a3b8', fontSize: '13px', fontWeight: 500,
              cursor: 'pointer', borderRadius: '8px', display: 'flex',
              alignItems: 'center', gap: '6px', transition: 'all 0.15s',
            }}
            onMouseEnter={(e) => { e.target.style.color = '#e2e8f0'; e.target.style.background = 'rgba(255,255,255,0.04)'; }}
            onMouseLeave={(e) => { e.target.style.color = '#94a3b8'; e.target.style.background = 'transparent'; }}
            >
              {item.icon}
              {item.label}
            </button>
          ))}
        </div>
      </div>

      {/* Search button */}
      <button style={{
        display: 'flex', alignItems: 'center', gap: '8px',
        padding: '8px 20px', background: 'rgba(255,255,255,0.04)',
        border: '1px solid rgba(255,255,255,0.08)', borderRadius: '10px',
        color: '#94a3b8', fontSize: '13px', cursor: 'pointer',
      }}>
        <Search size={15} />
        Search music...
        <kbd style={{
          padding: '2px 6px', background: 'rgba(255,255,255,0.08)',
          borderRadius: '4px', fontSize: '11px', marginLeft: '8px'
        }}>⌘K</kbd>
      </button>
    </nav>
  );
}

export default Navbar;
