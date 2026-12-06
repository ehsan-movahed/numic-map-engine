# Numic Map Engine — Behbahan

A lightweight MapLibre GL JS prototype for selecting and searching locations in Behbahan.

## Current features
- OpenFreeMap vector basemap (no Google Maps API key)
- Behbahan initial viewport
- Click-to-select coordinates and draggable marker
- Browser geolocation (permission-based)
- Place search through public Nominatim
- Responsive Persian RTL interface
- Coordinate copy and navigation controls

## Run
Serve index.html through a static web server (recommended; geolocation and clipboard may not work from file://). GitHub Pages or any static host can serve it.

## Attribution and data
Basemap is provided by OpenFreeMap and uses OpenStreetMap-derived data. Keep visible attribution. OSM data is under ODbL. Public Nominatim is for prototype usage only; obey its usage policy and do not depend on it for production-scale search. Use a compliant hosted or contracted geocoder for production.

## Supabase persistence
This prototype does not save coordinates to Supabase yet. No Supabase connector or project credentials were available in connected tools. Never expose a service-role key in browser code. Production persistence should use a table, Row Level Security, authenticated ownership, and only the public anon key in client-side code.

## Next engineering tasks
- Validate Persian glyph shaping and glyph coverage against the chosen vector style; configure MapLibre RTL plugin if required.
- Add category-aware Numic business/POI overlays from verified OSM attributes and Numic-owned data.
- Implement secure Supabase save/load with RLS and migrations.
- Evaluate self-hosted OSM extract/vector tiles and compliant geocoding for production traffic.
