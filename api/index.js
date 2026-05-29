const express = require('express');
const cors = require('cors');
const fs = require('fs');
const path = require('path');
const axios = require('axios');

const app = express();
app.use(cors());
app.use(express.json());

const MEGAN_API = 'https://apis.megan.qzz.io';
const MEGAN_KEY = 'megan_admin_master';
const DATA_DIR = path.join(__dirname, '..', 'data', 'countries');

let countryCache = {};
let artistCache = [];

function loadData() {
    countryCache = {};
    artistCache = [];
    if (fs.existsSync(DATA_DIR)) {
        const files = fs.readdirSync(DATA_DIR).filter(f => f.endsWith('.json') && !f.startsWith('_'));
        files.forEach(file => {
            try {
                const data = JSON.parse(fs.readFileSync(path.join(DATA_DIR, file), 'utf-8'));
                countryCache[file.replace('.json', '')] = data;
                ['secular', 'gospel'].forEach(cat => {
                    (data?.categories?.[cat]?.artists || []).forEach(artist => {
                        if (artist.name && artist.topSongs?.length > 0 && artist.channel?.image) {
                            artistCache.push({ ...artist, country: data.country, countryCode: data.code, flag: data.flag, continent: data.continent, category: cat });
                        }
                    });
                });
            } catch(e) {}
        });
    }
    console.log(`Loaded ${artistCache.length} artists with images`);
}

loadData();

// Banner - use artists WITH images and songs
app.get('/api/homepage', async (req, res) => {
    // Pick 5 random artists that have channel images AND songs
    const eligible = artistCache.filter(a => a.channel?.image && a.topSongs?.length > 0);
    const banner = eligible.sort(() => Math.random() - 0.5).slice(0, 5);
    
    const trending = eligible.sort(() => Math.random() - 0.5).slice(0, 20);
    
    const topArtists = eligible
        .filter(a => a.topSongs?.[0]?.views)
        .sort((a, b) => (b.topSongs[0]?.views || 0) - (a.topSongs[0]?.views || 0))
        .slice(0, 10);
    
    const countries = Object.entries(countryCache)
        .filter(([,d]) => d.code)
        .map(([,d]) => ({
            code: d.code, name: d.country, flag: d.flag, continent: d.continent,
            totalArtists: (d.categories?.secular?.count || 0) + (d.categories?.gospel?.count || 0)
        }))
        .filter(c => c.totalArtists > 0);
    
    res.json({
        success: true,
        banner,
        trending,
        topArtists,
        countries,
        stats: {
            artists: artistCache.length,
            songs: artistCache.reduce((s,a) => s + (a.songCount || 0), 0),
            countries: countries.length
        }
    });
});

// Countries
app.get('/api/countries', (req, res) => {
    const countries = Object.entries(countryCache)
        .filter(([,d]) => d.code)
        .map(([,d]) => ({
            code: d.code, name: d.country, flag: d.flag, continent: d.continent,
            secularArtists: d.categories?.secular?.count || 0,
            gospelArtists: d.categories?.gospel?.count || 0,
            totalArtists: (d.categories?.secular?.count || 0) + (d.categories?.gospel?.count || 0)
        }))
        .filter(c => c.totalArtists > 0)
        .sort((a,b) => b.totalArtists - a.totalArtists);
    res.json({ success: true, count: countries.length, countries });
});

// Country detail
app.get('/api/country/:code', (req, res) => {
    for (const [, data] of Object.entries(countryCache)) {
        if ((data.code || '').toUpperCase() === req.params.code.toUpperCase())
            return res.json({ success: true, country: data });
    }
    res.status(404).json({ error: 'Not found' });
});

// Artists
app.get('/api/artists', (req, res) => {
    let results = [...artistCache];
    if (req.query.country) results = results.filter(a => a.countryCode === req.query.country);
    if (req.query.category) results = results.filter(a => a.category === req.query.category);
    const start = parseInt(req.query.offset) || 0;
    const end = start + (parseInt(req.query.limit) || results.length);
    res.json({ success: true, total: results.length, artists: results.slice(start, end) });
});

// Artist detail
app.get('/api/artist/:name', (req, res) => {
    const name = req.params.name.toLowerCase().replace(/-/g, ' ');
    const artist = artistCache.find(a => a.name?.toLowerCase() === name);
    if (!artist) return res.status(404).json({ error: 'Not found' });
    const similar = artistCache.filter(a => a.country === artist.country && a.name !== artist.name).slice(0, 10);
    res.json({ success: true, artist, similar });
});

// Search
app.get('/api/search', async (req, res) => {
    const q = (req.query.q || '').toLowerCase();
    const local = artistCache.filter(a => a.name?.toLowerCase().includes(q)).slice(0, 10);
    res.json({ success: true, query: q, local, youtube: [], spotify: [] });
});

// Genres
app.get('/api/genres', (req, res) => {
    res.json({ success: true, genres: [
        { name: 'Afrobeats', icon: '🕺' }, { name: 'Amapiano', icon: '🎹' },
        { name: 'Bongo Flava', icon: '🔥' }, { name: 'Genge', icon: '💥' },
        { name: 'K-Pop', icon: '💜' }, { name: 'Gospel', icon: '🙏' },
        { name: 'Bollywood', icon: '🎬' }, { name: 'Reggaeton', icon: '💃' }
    ]});
});

// Stats
app.get('/api/stats', (req, res) => {
    res.json({ success: true, totalArtists: artistCache.length, totalSongs: artistCache.reduce((s,a) => s + (a.songCount || 0), 0), totalCountries: Object.keys(countryCache).length });
});

// Health
app.get('/api/health', (req, res) => {
    res.json({ status: 'ok', artists: artistCache.length, songs: artistCache.reduce((s,a) => s + (a.songCount || 0), 0), countries: Object.keys(countryCache).length });
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => console.log(`Vibely API on port ${PORT} - ${artistCache.length} artists`));
module.exports = app;

// Beloved & Gangs endpoint
app.get('/api/beloved', (req, res) => {
    try {
        const data = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'categories', 'beloved.json'), 'utf-8'));
        res.json({ success: true, ...data });
    } catch (e) {
        res.json({ success: false, error: 'Beloved data not available' });
    }
});

// Add beloved artists to the main artist cache
function loadBelovedIntoCache() {
    try {
        const belovedPath = path.join(__dirname, '..', 'data', 'categories', 'beloved.json');
        if (fs.existsSync(belovedPath)) {
            const beloved = JSON.parse(fs.readFileSync(belovedPath, 'utf-8'));
            const allBeloved = [...(beloved.beloved || []), ...(beloved.gangs || [])];
            allBeloved.forEach(artist => {
                if (!artistCache.find(a => a.name === artist.name)) {
                    artistCache.push({
                        ...artist,
                        country: 'Global',
                        countryCode: 'GL',
                        flag: '🌟',
                        continent: 'Global',
                        category: 'beloved'
                    });
                }
            });
            console.log(`Loaded ${allBeloved.length} beloved/gang artists into cache`);
        }
    } catch (e) {}
}

// Call on startup
loadBelovedIntoCache();
