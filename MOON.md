# mote, as the Moon

A fork of [mote](https://github.com/3merillon/mote) by 3merillon (MIT, see
`LICENSE`) that draws the real Moon instead of a procedural Earth: measured
elevation and measured colour from space-agency data, no atmosphere, black sky,
hard sunlight.

## Run it

Needs Node 24 or newer to build, and desktop Chrome or Edge 157 or newer with a
strong WebGPU card (several GB of VRAM; upstream wants about 4.2 GB at full
room) to run. Firefox, Safari and phones cannot run mote yet.

```sh
npm install
npm run dev        # then open http://localhost:5200
npm run build      # typecheck + production build into dist/
npm run check      # upstream checks; needs real Chrome on a real card
```

You start above Copernicus crater (9.6N, 20.1W) in afternoon light. Fly out to
orbit for the near-side maria, or down into the crater. The time control still
runs a day in 24 minutes when set going; a real lunar day is 29.5 Earth days,
which this prototype does not simulate.

## Data and credit

From NASA's CGI Moon Kit (SVS 4720, https://science.nasa.gov/svs/cgi-moon-kit/):

- Elevation: LOLA gridded data, `ldem_16_uint.tif` (5760x2880, 16 px/degree,
  half-metre steps rel. to the 1737.4 km sphere).
- Colour: Hapke-normalized LROC WAC mosaic, `lroc_color_2k.jpg` (2048x1024).
  Its lighting is already removed, so the engine's sun does not shade it twice.

Credit: NASA/Goddard Scientific Visualization Studio (Ernie Wright) and the LRO
LROC and LOLA instrument teams. The same credit is on the start screen.

In the repo, under `public/moon/`:

- `lroc_color_2k.jpg` — as downloaded (448 KB).
- `moon_elev_2880x1440_i16.raw` — the LOLA grid averaged 2x2 to 2880x1440
  (8 px/degree, about 3.8 km/px at the equator), int16 little-endian
  half-metres, equirectangular (lon -180..180, lat 90..-90), 8.3 MB.

Staging, hashes, landmark checks and the conversion script live outside the
repo in `../mote-moon-data/` (`README.md`, `convert_moon_data.py`). To redo the
elevation file: download `ldem_16_uint.tif` from the SVS page, run that script
to get `out/moon_elev_5760x2880_i16.raw`, then average each 2x2 block (rounded)
into the 2880x1440 file. The colour file needs no conversion.

## What changed vs upstream

- `src/shaders/field.wgsl` — radius 1737.4 km (root cell and level sizes in
  metres unchanged, so detail scales, stones and heights keep their meaning;
  the Moon simply fills fewer root bricks). No mountain lift, no rock beds, no
  snow, no sand; procedural octave reduced to regolith detail below the data;
  `Place` gains a measured `albedo`, and `ground_colour` returns it with fine
  grain and slope shading instead of the Earth palette. `moon_uv` maps a
  direction onto the data maps (north pole +y, near side facing +x, east
  towards -z because the world is right-handed; longitude is
  `atan2(-z, x)`, checked against Copernicus, Tycho and Mare Crisium).
- `src/shaders/moon-elev.wgsl`, `moon-colour.wgsl` — new. Sample the LOLA
  elevation (r16sint, binding 11, bilinear by hand) and the LROC colour
  (rgba8unorm-srgb, bindings 12-13).
- `src/shaders/refine.wgsl` — down to level 10 (256 m cells) each level moves
  the parent's surface towards the measured elevation by a bounded step
  (at most 1.5 cells), so neighbours and parents still meet. Below that, the
  procedural octave is the detail.
- `src/shaders/emit.wgsl`, `check-exact.wgsl` — splat and exact-picture colour
  sample the LROC albedo.
- `src/shaders/skin.wgsl`, `gather.wgsl` — grey regolith stones, no moss, rough
  surface; stones everywhere, not thinned by sand or snow.
- `src/shaders/air.wgsl`, `src/gpu/air.ts` — sea level is the 1737.4 km sphere;
  the medium scatters and absorbs nothing, so the sky is black, there is no
  haze, and sunlight is neutral and hard.
- `src/world/ground.ts` — loads `public/moon/` into GPU textures and binds them
  (refine: elevation; emit splats: colour + sampler). Exposes them as
  `ground.moon` for the checks.
- `src/check/again.ts`, `src/check/check.ts` — the checks' refine and exact
  passes bind the same textures.
- `src/world/day.ts` — axial tilt 1.5 degrees. `src/main.ts` — start above
  Copernicus. `index.html` — data credit on the start screen.

## Limits, honestly

- Resolution: 2k colour (about 5.3 km/px) and 8 px/degree elevation in this
  prototype. Craters smaller than a few kilometres are procedural, not real.
  Detail below the data (levels past 10) is plausible regolith, invented.
- The colour mosaic is filled from LOLA albedo beyond about +/-70 degrees
  latitude, and equirectangular maps stretch at the poles.
- B-spline weights are control points, not surface samples: the drawn surface
  is the DEM smoothed by the spline, and each level's correction is bounded,
  so sharp crater rims are softened and may lag the data where it is steepest.
- Seen running on a real card (2026-12-24): the start above Copernicus and
  the orbit view both render, maria in their true places, no seams seen.
  The first frame was too white at ground level with stones like dark river
  pebbles, so the look was then tuned: the colour mosaic is display-stretched
  (mean near 0.75 in sRGB) and is now scaled by `ALBEDO_SCALE` 0.25 to true
  albedo (highland about 0.16, mare about 0.05), orbit exposure opens up by
  2.2 times to compensate, stones are blockier, less flattened, and tinted
  half by the local ground. Stone density was then cut again, from 0.45 to
  `STONE_DENSITY` 0.08 of the Earth share, with the small classes (under
  about 9 cm) thinned to about a third of that: by the coverage arithmetic
  in `stones.wgsl` (`COVERS` 0.16 a class if every place is taken) the
  classes together covered a quarter or more of the ground at 0.45, where
  Apollo photographs show powder with rocks covering a few percent. At 0.08
  the model gives about 3 to 5 percent in all, 2 to 3.5 percent of it in
  stones over about 9 cm, more in rocky patches. Ground grain was
  strengthened a little (0.45 to 0.60) so the powder keeps its texture with
  the pebbles gone. That tuning is itself not yet seen; it was worked out
  from the map's numbers, the coverage arithmetic and the tone curve.

## Next steps

1. Look at the tuned ground and orbit views; adjust `ALBEDO_SCALE`, the orbit exposure gain, or `STONE_DENSITY` if they overshoot.
2. Higher tiers: `ldem_64` elevation (64 px/degree) and 8k colour from the
   same kit; then SLDEM2015 or JAXA Kaguya Multiband Imager (about 59 m/px,
   credit ©JAXA/SELENE).
3. Local hero tiles: LROC NAC and Kaguya Terrain Camera over Apollo sites.
4. Polar mosaics to replace the filled caps.
