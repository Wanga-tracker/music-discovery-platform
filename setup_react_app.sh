#!/bin/bash

echo "🎵 MUSIC DISCOVERY PLATFORM - REACT SETUP"
echo "=========================================="
echo ""

cd ~/music-discovery-platform

# Create React app with Vite
echo "📦 Creating React app..."
npm create vite@latest frontend -- --template react 2>/dev/null || echo "Vite already exists"

cd frontend

# Install dependencies
echo "📦 Installing dependencies..."
npm install react-router-dom react-icons axios zustand framer-motion react-audio-player 2>/dev/null

# Install dev dependencies
npm install -D tailwindcss postcss autoprefixer @tailwindcss/forms 2>/dev/null

# Initialize Tailwind
npx tailwindcss init -p 2>/dev/null

echo ""
echo "✅ React app created!"
echo ""
echo "📂 Project structure:"
ls -la

