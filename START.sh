#!/bin/bash
echo "🌿 Starting CleanCity AI..."
cd "$(dirname "$0")/backend"
npm install --silent
echo "✅ Server starting at http://localhost:4000"
echo "📋 Demo accounts:"
echo "   arjun@demo.com / demo123"
echo "   priya@demo.com / demo123"
echo "   admin@demo.com / admin123"
node server.js
