# # Clean India – AI-Based Smart Garbage Reporting System

AI-powered smart waste management system that allows users to report garbage using images and live location. The application analyzes the uploaded image, calculates a dirtiness index, and forwards complaints to the Nagar Nigam for timely cleaning.

## Tech Stack
| Layer      | Technology                                  |
|------------|---------------------------------------------|
| Frontend   | HTML + CSS + JavaScript (no frameworks)     |
| Backend    | Node.js + Express.js                        |
| Database   | `parkease-db.json` (flat JSON file)         |
| Maps       | Google Maps JavaScript API                  |
| Language   | JavaScript only (frontend + backend)        |

---

## 🚀 Setup & Run

### 1. Install backend dependencies
```bash
cd backend
npm install
```

### 2. Start the server
```bash
node server.js
# → http://localhost:4000
```

The server automatically serves the **frontend** as static files.  
Open your browser at **http://localhost:4000** — that's it!

---

## 🔐 Demo Accounts

| Email              | Password  | Role    |
|--------------------|-----------|---------|
| arjun@demo.com     | demo123   | citizen |
| priya@demo.com     | demo123   | citizen |
| admin@demo.com     | admin123  | admin   |

---

## 📁 Project Structure

```
cleancity-vanilla/
├── backend/
│   ├── server.js          # Express REST API + serves frontend
│   ├── parkease-db.json   # JSON database (all data lives here)
│   └── package.json
└── frontend/              # Pure HTML + CSS + JS (no build step)
    ├── index.html         # App shell + Google Maps script tag
    ├── css/
    │   └── style.css      # All styles (light + dark theme)
    └── js/
        ├── constants.js   # Constants, utils, helpers, API fetch
        ├── state.js       # Global app state object
        ├── pages.js       # Page renderers (return HTML strings)
        └── app.js         # Auth, routing, sidebar, map, events
```

## 🗺️ API Endpoints

| Method | Endpoint                 | Description                   |
|--------|--------------------------|-------------------------------|
| POST   | /api/auth/login          | Login                         |
| POST   | /api/auth/signup         | Sign up                       |
| GET    | /api/reports             | All reports                   |
| POST   | /api/reports             | Submit report (+10 pts)       |
| PATCH  | /api/reports/:id/status  | Update status (admin)         |
| GET    | /api/users               | All users (for leaderboard)   |
| PATCH  | /api/users/:id/adopt     | Adopt a street                |
| GET    | /api/health              | Health check                  |

## ✨ Features

- 🔐 Auth — Login / Signup backed by `parkease-db.json`
- 📸 Waste reporting — photo upload, GPS, AI type detection
- 🗺️ Live Map — Google Maps with colored pins + heatmap
- 📊 Area Cleanliness Index with animated progress bars
- ⏱️ Escalation timers (72hr SLA tracking)
- 🏆 Leaderboard with podium + badges
- 🏘️ Adopt a Street program
- 🛡️ Admin panel — status management + route optimizer
- 🌙 Dark / Light mode (persisted in localStorage)
- 💾 All data persisted in `parkease-db.json`
