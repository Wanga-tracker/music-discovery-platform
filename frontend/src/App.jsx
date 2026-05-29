import { useState } from 'react';
import { BrowserRouter as Router, Routes, Route } from 'react-router-dom';
import Navbar from './components/Navbar';
import HomePage from './pages/HomePage';
import CountryPage from './pages/CountryPage';
import ArtistPage from './pages/ArtistPage';
import SearchPage from './pages/SearchPage';
import Player from './components/Player';
import CookieModal from './components/CookieModal';
import { useMusicStore } from './store/musicStore';
import './styles/globals.css';

function App() {
  const [showCookie, setShowCookie] = useState(true);
  const { currentTrack } = useMusicStore();

  return (
    <Router>
      <div className="app-container">
        <Navbar />
        <main className="main-content">
          <Routes>
            <Route path="/" element={<HomePage />} />
            <Route path="/country/:code" element={<CountryPage />} />
            <Route path="/artist/:id" element={<ArtistPage />} />
            <Route path="/search" element={<SearchPage />} />
          </Routes>
        </main>
        {currentTrack && <Player />}
        {showCookie && <CookieModal onAccept={() => setShowCookie(false)} />}
      </div>
    </Router>
  );
}

export default App;
