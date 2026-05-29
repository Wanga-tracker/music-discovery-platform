// Add these routes to api/index.js instead of the ffmpeg ones

// ==================== AUDIO PROCESSING (via Megan API) ====================

// List available audio effects from Megan API
app.get('/api/audio/effects', async (req, res) => {
    try {
        const response = await axios.get(`${MEGAN_API}/api/audio/list?apikey=${MEGAN_KEY}`, { timeout: 5000 });
        res.json({ success: true, source: 'Megan APIs', ...response.data });
    } catch (e) {
        // Fallback list
        res.json({
            success: true,
            effects: [
                'bass', 'speed', 'nightcore', '8d', 'slowed-reverb',
                'vocal-extract', 'reverse', 'fade', 'equalizer'
            ]
        });
    }
});

// Apply audio effect (proxy to Megan API)
app.get('/api/audio/apply', async (req, res) => {
    const { effect, url } = req.query;
    if (!effect || !url) {
        return res.status(400).json({ error: 'Missing effect or url parameter' });
    }
    
    try {
        const response = await axios.get(
            `${MEGAN_API}/api/audio/${effect}?url=${encodeURIComponent(url)}&apikey=${MEGAN_KEY}`,
            { timeout: 30000 }
        );
        res.json({ success: true, source: 'Megan APIs', ...response.data });
    } catch (e) {
        res.status(500).json({ error: 'Audio effect failed: ' + e.message });
    }
});

// Get vocals (via Megan API converter)
app.get('/api/audio/vocals', async (req, res) => {
    const { q } = req.query;
    if (!q) return res.status(400).json({ error: 'Missing query' });
    
    try {
        // First get download URL from Megan
        const dlRes = await axios.get(`${MEGAN_API}/download/audio?q=${encodeURIComponent(q)}&apikey=${MEGAN_KEY}`, { timeout: 15000 });
        const audioUrl = dlRes.data?.downloadUrl || dlRes.data?.proxyUrl;
        
        if (!audioUrl) return res.status(500).json({ error: 'Could not get audio URL' });
        
        res.json({
            success: true,
            message: 'Audio URL ready for processing',
            audioUrl,
            effects: [
                { name: 'Bass Boost', endpoint: `/api/audio/apply?effect=bass&url=${encodeURIComponent(audioUrl)}` },
                { name: 'Speed Up', endpoint: `/api/audio/apply?effect=speed&url=${encodeURIComponent(audioUrl)}` },
                { name: '8D Audio', endpoint: `/api/audio/apply?effect=8d&url=${encodeURIComponent(audioUrl)}` },
                { name: 'Nightcore', endpoint: `/api/audio/apply?effect=nightcore&url=${encodeURIComponent(audioUrl)}` },
            ]
        });
    } catch (e) {
        res.status(500).json({ error: 'Failed to get audio: ' + e.message });
    }
});

// Converter tools (via Megan API)
app.get('/api/audio/converter', (req, res) => {
    res.json({
        success: true,
        tools: [
            { name: 'Video to MP3', endpoint: '/api/download?q=SONG_NAME' },
            { name: 'Video to GIF', note: 'Use Megan API /api/converter/video-to-gif' },
            { name: 'Image to Sticker', note: 'Use Megan API /api/converter/img-to-sticker' },
        ]
    });
});
