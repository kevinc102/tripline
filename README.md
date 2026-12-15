# Tripline

A travel journal you can share with friends: record the route you took stop by stop, rate each place, and browse places your friends visited.

Static site, no build step. Open `index.html` from any static host.

- `config.js` holds the Supabase project URL and publishable key (both public by design).
- `supabase-setup.sql` creates the tables, access rules and photo bucket. Run it once in the Supabase SQL Editor.
- `vendor/` holds supabase-js, Leaflet, d3 and topojson-client.
- `cities.json` is the city list (GeoNames, CC BY 4.0).

Map tiles © OpenStreetMap contributors. Place search by Photon.
