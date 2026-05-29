import { useState } from 'react';

function CookieModal({ onAccept }) {
  return (
    <div style={{
      position: 'fixed', bottom: '100px', left: '50%', transform: 'translateX(-50%)', zIndex: 10000,
      animation: 'slideUp 0.6s ease-out',
    }}>
      <div style={{
        background: 'rgba(26, 26, 46, 0.98)', backdropFilter: 'blur(20px)',
        border: '1px solid rgba(124, 58, 237, 0.3)', borderRadius: '20px', padding: '28px',
        maxWidth: '450px', boxShadow: '0 20px 60px rgba(124, 58, 237, 0.3)',
      }}>
        <div style={{ display: 'flex', alignItems: 'center', gap: '16px', marginBottom: '20px' }}>
          <span style={{ fontSize: '40px' }}>🍪</span>
          <div>
            <h3 style={{ color: '#c084fc', margin: 0, fontSize: '18px', fontWeight: 700 }}>Enhance Your Experience</h3>
            <p style={{ color: '#94a3b8', fontSize: '13px', margin: '6px 0 0' }}>
              We use cookies to remember your favorites & playlists. No personal data collected.
            </p>
          </div>
        </div>
        <div style={{ display: 'flex', gap: '12px' }}>
          <button onClick={onAccept} style={{
            flex: 1, padding: '14px', background: 'linear-gradient(135deg, #7c3aed, #a78bfa)',
            border: 'none', borderRadius: '14px', color: '#fff', fontWeight: 600, cursor: 'pointer',
          }}>Accept & Continue</button>
          <button onClick={onAccept} style={{
            padding: '14px 24px', background: 'rgba(255,255,255,0.05)',
            border: '1px solid rgba(255,255,255,0.1)', borderRadius: '14px',
            color: '#94a3b8', fontWeight: 500, cursor: 'pointer',
          }}>Maybe Later</button>
        </div>
      </div>
    </div>
  );
}

export default CookieModal;
