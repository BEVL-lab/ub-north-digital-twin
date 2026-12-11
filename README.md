<p>
  <a href="https://archplan.buffalo.edu/research/research-centers/bevl.html">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="assets/bevl-logo-white.png">
      <img src="assets/bevl-logo-black.png" width="360" alt="University at Buffalo, Building and Environment Visualization Lab, School of Architecture and Planning">
    </picture>
  </a>
</p>

# UB North Campus Digital Twin

Live site: https://bevl-lab.github.io/ub-north-digital-twin/

A digital twin of the University at Buffalo North Campus by the [Building and Environment Visualization Lab (BEVL)](https://archplan.buffalo.edu/research/research-centers/bevl.html), School of Architecture and Planning, University at Buffalo. Contact: ap-bevl@buffalo.edu

It joins four things in one page that runs in the browser:

- **The place**: the campus in 3D, with every building, tree and the ground measured from public LiDAR.
- **The physics**: simulations of sun, wind and outdoor thermal comfort run on that model.
- **The link to the real campus**: live public weather, creek and alert readings, and the positions of the lab's seven microclimate sensors.
- **The what-if**: the new engineering building, Russell L. Agrusa Hall, on or off; trees from the LiDAR scan or from the UB tree inventory; trees and shade you place yourself.

This folder is the whole site. Put it on any static web host and open `index.html`.
Nothing needs to be installed or built.

## What is in it

- `index.html`: the digital twin.
- `assets/`: the BEVL logo, white for the site and black for this page on a light background.
- `data/`: the 3D model and the results.
  - `meta.json`, `arrays.json`, `buildings.json`, `ground.jpg`: the site frame, the terrain, 27,549 trees, 883 buildings and the ground picture, for the 3.07 km square around the campus.
  - `inventory.json`: the 4,939 trees of the UB tree inventory, the second tree source.
  - `areas.json`: the campus boundary, the LiDAR extent, the two study squares (Knox Plaza and the Agrusa Hall site) and the 77 avoided places from the campus survey map.
  - `seas.json`: the massing of Agrusa Hall (six volumes) and the summary of its effect.
  - `tiles.json`: the 293 analysis tiles of 100 m with their seasonal scores.
  - `layers.json` and `layers/`: 30 result maps stored as PNG images (see "Result maps" below).
  - `utci_terms.json`: the coefficients of the UTCI formula, used for the live "feels like" estimate.
  - `points.json`: field points shown as pins. For now, the seven microclimate sensors (air temperature and relative humidity) with their positions and installation photos; their readings are not added yet.

## What the buttons show

- **Results**: seasonal comfort (summer, late autumn, winter), direct sun on December 21 and June 21, and sky view, computed with Ladybug Tools on 151,324 sensor points; heat stress in July, cold stress in January and wind comfort in January for the whole campus, computed with the Infrared.city SDK; and wind speed at Knox Plaza for one test case (southwest wind, 5 m/s at 10 m), computed with Eddy3D. Heat and cold stress come in two versions that differ only in the trees: the LiDAR scan and the UB tree inventory.
- **Agrusa Hall**: the 300 m square around the new building, without it and with it, June 1 to August 31, 10 AM to 4 PM: direct sun hours, sky view, hours with heat stress, no stress and cold stress, and mean UTCI; and wind speed near the ground for one southwest wind test (5 m/s at 10 m), computed with Eddy3D. "Change" shows with minus without.
- **Now**: live public readings, read by the browser when the panel opens: the Buffalo airport weather station and alerts and forecast (National Weather Service), a forecast model for the campus point (Open-Meteo), a "feels like" estimate worked out from it, and the Ellicott Creek gauge (U.S. Geological Survey). None of these readings comes from a sensor on campus.
- **Data points**: the seven campus microclimate sensors as pins. Each pin shows when its spot is in sun or shade on the chosen day.
- **Sun hours**, **Build**, **Section**, **Measure**, **Walk**, **Meeting**: the same tools as in the North Tonawanda Corridor Heat Sandbox.

## Not in it yet

- Readings from the seven campus sensors.

Each sensor's readings can be added as a CSV file linked from its point (see "Change or add points").

## Open it on this computer

Double-click `Open digital twin.bat`. It starts a small web server for this computer only and opens the page in your browser (http://localhost:8766/index.html). Keep its black window open while you use it; close it to stop. Opening `index.html` directly does not work: the browser blocks a page opened from disk from reading its data files, and the page stops at "Failed to fetch". The launcher uses the Python that comes with Ladybug Tools, Rhino 8 or a Python install. The 3D library and fonts still come from the internet, so the computer needs to be online.

## Host it on GitHub Pages (about 15 minutes)

1. Create a repository on GitHub. A public repository makes the data public, so get the lab's approval first (see "Before it goes public").
2. Upload everything in this folder to the repository, keeping the folders as they are.
3. In the repository, open Settings, then Pages. Under "Build and deployment", choose "Deploy from a branch", pick the `main` branch and the `/ (root)` folder, and save.
4. After a minute or two the site is live at `https://<your-user>.github.io/<repository>/`.

## Run a meeting

1. Open the site on the presenter's laptop and choose Meeting, then "Start a meeting". A QR code appears.
2. People scan the code with their phone camera. No account or app is needed.
3. Switch on "Lead the meeting" so everyone follows your view, the time of day, and any point you open with "Show everyone".
4. Keep the presenter's browser tab open for the whole meeting. The session runs through it.

Do a test meeting on the venue Wi-Fi beforehand. Each person turns result maps on for themselves.

## Change or add points

Edit `data/points.json`. Each point has a position (`X`, `Y` in the site frame, or `lat` and `lon`), a name, and optional lists:

- `photos`: ordinary photos, each `{ "url": "data/photos/<file>.jpg", "caption": "..." }`
- `panos`: 360 photos, each `{ "url": "data/field/pano/<file>.jpg", "t": "2026-10-27 12:42" }`
- `thermals`: `{ "ir": "<thermal image>", "vis": "<ordinary photo>", "t": "2026-07-24 14:05" }`
- `sensor`: `{ "url": "data/field/hobo/<file>.csv" }` with a time column followed by readings
- `readings`: handheld values `{ "date", "airF", "rh", "windMph", "hiF" }`

Site frame: NAD83(2011) / UTM zone 17N (EPSG:6346), X = Easting - 679000, Y = Northing - 4762000. True north is 1.51 degrees counter-clockwise from the grid's +Y axis.

## Result maps

Each map is one PNG in `data/layers/` and one entry in `data/layers.json` with its grid: the south-west corner (`x0`, `y0`) in the site frame, the cell size `res` in meters, and the width and height in cells. The top row of the image is the north edge. Two encodings are used:

- `lut8`: an 8-bit grayscale image. Each pixel is an index into the value table for that map in `layers.json` (`luts`). Index 255 means no value. Used for the campus-wide maps (1536 x 1536 cells of 2 m).
- `u16`: a color image. The value is `lo + (red x 256 + green) x step`. A pixel with blue 255 means no value. Used for the seasonal maps (800 x 880 cells of 2.5 m), the Agrusa Hall maps (100 x 100 cells of 3 m, wind speed and wind direction included) and the Knox Plaza wind maps (281 x 233 cells of 2 m: speed in m/s, and the direction the air moves toward in degrees clockwise from the grid's +Y axis).

The numbers in the panels were checked against the lab's own tables: the campus statistics of the Infrared runs, the tile scores of the Ladybug runs, `SEAS_effect_summary_S1_minus_S0.csv` for Agrusa Hall, and the Knox Plaza wind summary (6,008 open-ground points, mean 0.83 m/s).

## Notes on the data

- Trees, LiDAR scan: 25,388 trees found in the 2019 leaf-off LiDAR scan, with height and crown size measured from it, plus 2,161 trees that are in the UB tree inventory and were not separated in the scan.
- Trees, UB tree inventory: the inventory records a height class, so each tree stands at the middle of its class, with the typical crown width of scanned trees of that height.
- Buildings: heights from the 2019 LiDAR scan on campus GIS and LiDAR-derived footprints. Eleven buildings finished after the scan carry a stand-in height and say so when tapped.
- Bridges: 13 bridges between buildings are drawn as raised walkways. They were found as narrow strips of the footprints that join two buildings, with a top lower than the building or a mapped walkway under them, using the LiDAR height above the ground at 0.5 m. Their top is from LiDAR; the scanner cannot see under a bridge, so the underside is set 3.5 m below the top (at least 3 m above the ground). Five low one-story links keep their own LiDAR height. The simulations of the Agrusa Hall comparison and the Infrared runs were made before this fix, with the bridges solid down to the ground.
- Agrusa Hall: massing only, in six volumes built from the construction drawings. No openings; the south frame and fins are taken as solid.
- Knox Plaza wind: one wind direction only (from 225 degrees, 5 m/s at 10 m), steady flow, 254 trees near the plaza as porous, leafless crowns. It shows a pattern, not a wind climate. The moving particles follow the simulated flow near the ground, sped up 30 times.
- Agrusa Hall wind: one wind direction (from 225 degrees, 5 m/s at 10 m), steady flow, without and with the building on the same mesh settings. The cells near the ground are about 6 m tall, so read the change between the two cases rather than the speeds; this model is coarser than the Knox Plaza one, so the two maps do not match. The moving particles follow the simulated flow near the ground, sped up 30 times.
- Sensors: positions come from the lab's deployment map. Each sensor is fixed to a tree. The photos in `data/photos/` (11 photos, 1000 x 1333 px) come from the same map and were taken when the sensors were installed.
- The ground picture is a schematic drawn from the campus GIS surfaces and tree crowns, not an aerial photo.
- The simulated results have not yet been compared with measurements on campus.
- Weather for the simulations: Buffalo Niagara International Airport typical year, TMYx 2011 to 2025.

## Before it goes public

A public repository shows everything in `data/`. Three things in it come from sources outside the lab, so confirm that they may be published. The page also shows the exact positions of the seven sensors, which stay outdoors unattended.

- `data/inventory.json` and the 2,161 inventory-only trees in `data/arrays.json`: positions, height classes and species names from the UB tree inventory.
- `data/seas.json`: the massing of Agrusa Hall, drawn from the construction drawings.
- The avoided places in `data/areas.json`, read off the campus survey map.

`data/inventory.json` can simply be deleted before uploading: the page then keeps the LiDAR trees only and says that the inventory is not in this copy. Taking out the other two needs a small change in `index.html` and in the data files.
