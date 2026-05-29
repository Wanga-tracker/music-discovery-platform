const API_BASE = 'http://localhost:3000/api';

// Countries
export async function getCountries() {
  const res = await fetch(`${API_BASE}/countries`);
  const data = await res.json();
  return data.countries || [];
}

// Single country
export async function getCountry(code) {
  const res = await fetch(`${API_BASE}/country/${code}`);
  const data = await res.json();
  return data.country || null;
}

// Artists (with filters)
export async function getArtists({ country, category, continent, limit } = {}) {
  const params = new URLSearchParams();
  if (country) params.set('country', country);
  if (category) params.set('category', category);
  if (continent) params.set('continent', continent);
  if (limit) params.set('limit', limit);
  
  const res = await fetch(`${API_BASE}/artists?${params}`);
  const data = await res.json();
  return data.artists || [];
}

// Single artist
export async function getArtist(name) {
  const res = await fetch(`${API_BASE}/artist/${encodeURIComponent(name)}`);
  const data = await res.json();
  return data.artist || null;
}

// Universal search
export async function searchAll(query) {
  const res = await fetch(`${API_BASE}/search?q=${encodeURIComponent(query)}`);
  return await res.json();
}

// Search local only
export async function searchLocal(query) {
  const res = await fetch(`${API_BASE}/search/local?q=${encodeURIComponent(query)}`);
  return await res.json();
}

// Genres
export async function getGenres() {
  const res = await fetch(`${API_BASE}/genres`);
  return await res.json();
}

// Stats
export async function getStats() {
  const res = await fetch(`${API_BASE}/stats`);
  return await res.json();
}

// Stream URL
export function getStreamUrl(videoId) {
  return `${API_BASE}/stream?q=${videoId}`;
}

// Download
export async function getDownloadUrl(query) {
  const res = await fetch(`${API_BASE}/download?q=${encodeURIComponent(query)}`);
  return await res.json();
}

// Lyrics
export async function getLyrics(query) {
  const res = await fetch(`${API_BASE}/lyrics?q=${encodeURIComponent(query)}`);
  return await res.json();
}

// Trending
export async function getTrending() {
  const res = await fetch(`${API_BASE}/trending`);
  return await res.json();
}

// Health
export async function getHealth() {
  const res = await fetch(`${API_BASE}/health`);
  return await res.json();
}
