# OfflineMap-Track-Mono

A **monolithic, fully offline** Pakistan map + vehicle tracking system. Combines the CDN tile server, road routing (GraphHopper), and React frontend into a single deployable package.

## Architecture

```
Browser → :3000 ─┬─ /tiles/  → MBTiles (Pakistan vector tiles)
                  ├─ /fonts/  → Offline glyphs (city/road labels)
                  ├─ /route   → GraphHopper proxy (road-snapped routes)
                  └─ /*       → React SPA (MapLibre + route visualization)
                  
                  GraphHopper → :8989 (internal, Java process)
```

## Quick Start

### Prerequisites
- **Node.js 18+** and **Java 17+**
- Pakistan OSM file: [download from Geofabrik](https://download.geofabrik.de/asia/pakistan-latest.osm.pbf) → place in `data/`

### 1. Install dependencies
```bash
npm run install:all
```

### 2. Generate map tiles (one-time, ~15 min)
```batch
scripts\GENERATE-TILES.bat
```

### 3. Build the React frontend
```bash
npm run build
```

### 4. Start the server
```bash
npm start
```
Open [http://localhost:3000](http://localhost:3000)

### 5. Enable routing (optional)
```batch
scripts\START-ROUTING.bat
```
First run builds the routing graph (~5 min, cached after).

## Project Structure

```
OfflineMap-Track-Mono/
├── package.json                 # Root scripts: install, build, start
├── graphhopper-config.yml       # GraphHopper configuration
│
├── server/                      # Express backend
│   ├── server.js                # Tiles + fonts + routing proxy + SPA
│   ├── package.json
│   └── fonts/                   # Offline font glyphs (auto-downloaded)
│
├── web/                         # React frontend
│   ├── src/
│   │   ├── components/Map.jsx   # MapLibre + route + hover markers
│   │   ├── App.jsx              # Layout + info panel
│   │   ├── main.jsx
│   │   └── index.css
│   ├── AWD472-Track-Record-SC.json
│   ├── vite.config.js
│   └── package.json
│
├── scripts/                     # Windows batch scripts
│   ├── GENERATE-TILES.bat
│   ├── START-SERVER.bat          # All-in-one: install + build + serve
│   └── START-ROUTING.bat         # Starts GraphHopper
│
└── data/                        # gitignored runtime data
    ├── pakistan-*.osm.pbf        # OSM extract
    ├── pakistan.mbtiles           # Generated tiles
    ├── graphhopper.jar           # Downloaded by script
    └── pakistan-ghrouting/        # Cached routing graph
```

## Development

For hot-reload development:
```bash
# Terminal 1: Start the backend
npm run dev:server

# Terminal 2: Start Vite dev server (proxies to :3000)
npm run dev
```

## Features

- 🗺️ **Offline vector map** of Pakistan with city/road labels
- 🚗 **Road-snapped routing** via GraphHopper — routes follow actual roads
- 📍 **Numbered checkpoint markers** with hover popups (location, time, direction)
- 🌙 **Dark theme** with glowing green route lines
- 🔌 **Zero internet** required after initial setup
- 📡 **LAN sharing** — share with teammates via `http://<LAN_IP>:3000`

## Source Repos

This monorepo combines:
- [Pakistan-Offline-Map-CDN](https://github.com/itxsamad1/Pakistan-Offline-Map-CDN) — CDN server
- [Testing-OfflineMapCDN](https://github.com/itxsamad1/Testing-OfflineMapCDN) — React frontend

## Data Sources

- [OpenStreetMap](https://openstreetmap.org) (ODbL) — Map data
- [Planetiler](https://github.com/onthegomap/planetiler) — Tile generation
- [MapLibre GL JS](https://maplibre.org) — Map rendering
- [GraphHopper](https://github.com/graphhopper/graphhopper) — Offline routing
