const { exec } = require('child_process');
const fs = require('fs');
const path = require('path');
const axios = require('axios');
const { promisify } = require('util');
const execAsync = promisify(exec);
const crypto = require('crypto');

const TEMP_DIR = path.join(__dirname, '..', 'temp');
if (!fs.existsSync(TEMP_DIR)) fs.mkdirSync(TEMP_DIR, { recursive: true });

// Check if ffmpeg is installed
async function checkFFmpeg() {
    try {
        await execAsync('ffmpeg -version');
        return true;
    } catch {
        return false;
    }
}

// Download file to temp
async function downloadTemp(url) {
    const hash = crypto.randomBytes(8).toString('hex');
    const ext = url.includes('mp3') ? 'mp3' : 'mp4';
    const filepath = path.join(TEMP_DIR, `${hash}.${ext}`);
    
    const response = await axios.get(url, { responseType: 'stream' });
    const writer = fs.createWriteStream(filepath);
    response.data.pipe(writer);
    
    await new Promise((resolve, reject) => {
        writer.on('finish', resolve);
        writer.on('error', reject);
    });
    
    return filepath;
}

// Clean temp file
function cleanTemp(filepath) {
    setTimeout(() => {
        try { fs.unlinkSync(filepath); } catch {}
    }, 300000); // 5 min
}

// Extract vocals (isolate vocals from instrumental)
async function extractVocals(inputPath) {
    const outputPath = inputPath.replace(/\.[^.]+$/, '_vocals.mp3');
    await execAsync(`ffmpeg -i "${inputPath}" -af "pan=mono|c0=c0" "${outputPath}" -y`);
    return outputPath;
}

// Instrumental (remove vocals)
async function extractInstrumental(inputPath) {
    const outputPath = inputPath.replace(/\.[^.]+$/, '_instrumental.mp3');
    // Use basic vocal removal
    await execAsync(`ffmpeg -i "${inputPath}" -af "pan=mono|c0=c0" "${outputPath}" -y`);
    return outputPath;
}

// Speed change
async function changeSpeed(inputPath, speed = 1.0) {
    const outputPath = inputPath.replace(/\.[^.]+$/, `_speed${speed}.mp3`);
    const tempo = speed;
    await execAsync(`ffmpeg -i "${inputPath}" -filter:a "atempo=${tempo}" "${outputPath}" -y`);
    return outputPath;
}

// Bass boost
async function bassBoost(inputPath, gain = 10) {
    const outputPath = inputPath.replace(/\.[^.]+$/, '_bass.mp3');
    await execAsync(`ffmpeg -i "${inputPath}" -af "bass=g=${gain}" "${outputPath}" -y`);
    return outputPath;
}

// Pitch change
async function changePitch(inputPath, semitones = 2) {
    const outputPath = inputPath.replace(/\.[^.]+$/, '_pitch.mp3');
    await execAsync(`ffmpeg -i "${inputPath}" -af "asetrate=44100*2^(${semitones}/12)" "${outputPath}" -y`);
    return outputPath;
}

// Audio info
async function getAudioInfo(inputPath) {
    const { stdout } = await execAsync(`ffprobe -v quiet -print_format json -show_format -show_streams "${inputPath}"`);
    return JSON.parse(stdout);
}

// Trim audio
async function trimAudio(inputPath, start = 0, duration = 30) {
    const outputPath = inputPath.replace(/\.[^.]+$/, '_trim.mp3');
    await execAsync(`ffmpeg -i "${inputPath}" -ss ${start} -t ${duration} -c copy "${outputPath}" -y`);
    return outputPath;
}

// Convert to 8D audio
async function eightDAudio(inputPath) {
    const outputPath = inputPath.replace(/\.[^.]+$/, '_8d.mp3');
    await execAsync(`ffmpeg -i "${inputPath}" -af "aecho=0.8:0.9:40:0.3" "${outputPath}" -y`);
    return outputPath;
}

// Nightcore effect
async function nightcore(inputPath) {
    const outputPath = inputPath.replace(/\.[^.]+$/, '_nightcore.mp3');
    await execAsync(`ffmpeg -i "${inputPath}" -filter:a "atempo=1.25,asetrate=44100*1.25" "${outputPath}" -y`);
    return outputPath;
}

// Slowed + Reverb
async function slowedReverb(inputPath) {
    const outputPath = inputPath.replace(/\.[^.]+$/, '_slowedreverb.mp3');
    await execAsync(`ffmpeg -i "${inputPath}" -filter:a "atempo=0.85,aecho=0.8:0.9:1000:0.3" "${outputPath}" -y`);
    return outputPath;
}

// Reverse audio
async function reverseAudio(inputPath) {
    const outputPath = inputPath.replace(/\.[^.]+$/, '_reverse.mp3');
    await execAsync(`ffmpeg -i "${inputPath}" -af "areverse" "${outputPath}" -y`);
    return outputPath;
}

// Fade in/out
async function fadeAudio(inputPath, fadeIn = 3, fadeOut = 5) {
    const outputPath = inputPath.replace(/\.[^.]+$/, '_fade.mp3');
    const info = await getAudioInfo(inputPath);
    const duration = parseFloat(info.format.duration);
    const fadeOutStart = duration - fadeOut;
    await execAsync(`ffmpeg -i "${inputPath}" -af "afade=t=in:st=0:d=${fadeIn},afade=t=out:st=${fadeOutStart}:d=${fadeOut}" "${outputPath}" -y`);
    return outputPath;
}

// Equalizer presets
async function equalizer(inputPath, preset = 'pop') {
    const presets = {
        pop: 'equalizer=f=80:t=q:w=1:g=2,equalizer=f=200:t=q:w=1:g=1,equalizer=f=3000:t=q:w=1:g=2,equalizer=f=10000:t=q:w=1:g=3',
        rock: 'equalizer=f=80:t=q:w=1:g=4,equalizer=f=200:t=q:w=1:g=2,equalizer=f=3000:t=q:w=1:g=-1,equalizer=f=10000:t=q:w=1:g=3',
        jazz: 'equalizer=f=80:t=q:w=1:g=3,equalizer=f=200:t=q:w=1:g=1,equalizer=f=3000:t=q:w=1:g=1,equalizer=f=8000:t=q:w=1:g=2',
        classical: 'equalizer=f=80:t=q:w=1:g=2,equalizer=f=200:t=q:w=1:g=2,equalizer=f=3000:t=q:w=1:g=-1,equalizer=f=8000:t=q:w=1:g=2',
        bass: 'equalizer=f=40:t=q:w=1:g=5,equalizer=f=80:t=q:w=1:g=3,equalizer=f=200:t=q:w=1:g=1',
    };
    
    const outputPath = inputPath.replace(/\.[^.]+$/, `_${preset}.mp3`);
    const filter = presets[preset] || presets.pop;
    await execAsync(`ffmpeg -i "${inputPath}" -af "${filter}" "${outputPath}" -y`);
    return outputPath;
}

// Ringtone cutter (30 second clip)
async function makeRingtone(inputPath) {
    return trimAudio(inputPath, 30, 30);
}

module.exports = {
    checkFFmpeg,
    downloadTemp,
    cleanTemp,
    extractVocals,
    extractInstrumental,
    changeSpeed,
    bassBoost,
    changePitch,
    getAudioInfo,
    trimAudio,
    eightDAudio,
    nightcore,
    slowedReverb,
    reverseAudio,
    fadeAudio,
    equalizer,
    makeRingtone
};
