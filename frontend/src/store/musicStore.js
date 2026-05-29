import { create } from 'zustand';

const useMusicStore = create((set, get) => ({
  currentTrack: null,
  isPlaying: false,
  queue: [],
  queueIndex: -1,
  volume: 0.8,
  progress: 0,
  duration: 0,
  isDownloading: false,
  downloadProgress: 0,
  
  setTrack: (track) => set({ currentTrack: track, isPlaying: true }),
  togglePlay: () => set((state) => ({ isPlaying: !state.isPlaying })),
  
  setQueue: (tracks, startIndex = 0) => set({
    queue: tracks, queueIndex: startIndex,
    currentTrack: tracks[startIndex], isPlaying: true
  }),
  
  nextTrack: () => {
    const { queue, queueIndex } = get();
    if (queueIndex < queue.length - 1) {
      set({ queueIndex: queueIndex + 1, currentTrack: queue[queueIndex + 1], isPlaying: true });
    }
  },
  
  prevTrack: () => {
    const { queue, queueIndex } = get();
    if (queueIndex > 0) {
      set({ queueIndex: queueIndex - 1, currentTrack: queue[queueIndex - 1], isPlaying: true });
    }
  },
  
  setDownloadProgress: (progress) => set({ downloadProgress: progress, isDownloading: progress < 100 }),
  
  favorites: JSON.parse(localStorage.getItem('favorites') || '[]'),
  toggleFavorite: (track) => {
    const favorites = get().favorites;
    const exists = favorites.find(f => f.videoId === track.videoId);
    const newFavorites = exists ? favorites.filter(f => f.videoId !== track.videoId) : [...favorites, track];
    localStorage.setItem('favorites', JSON.stringify(newFavorites));
    set({ favorites: newFavorites });
  }
}));

export { useMusicStore };
