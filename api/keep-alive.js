// This endpoint pings Megan API to keep Render awake
const axios = require('axios');

module.exports = async (req, res) => {
  const MEGAN = 'https://apis.megan.qzz.io';
  const KEY = 'megan_admin_master';
  
  try {
    await Promise.all([
      axios.get(`${MEGAN}/api/health?apikey=${KEY}`, { timeout: 5000 }),
      axios.get(`${MEGAN}/api/status`, { timeout: 5000 })
    ]);
    res.json({ success: true, message: 'Render is awake' });
  } catch (e) {
    res.json({ success: false, message: 'Render may be sleeping' });
  }
};
