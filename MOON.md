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
- Colour: Hapke-normalized LROC WAC mosaic,
  `lroc_color_16bit_srgb_8k.tif` (8192x4096). Its lighting is already
  removed, so the engine's sun does not shade it twice.

Credit: NASA/Goddard Scientific Visualization Studio (Ernie Wright) and the LRO
LROC and LOLA instrument teams. The same credit is on the start screen.

In the repo, under `public/moon/`:

- `lroc_color_8k.jpg` — the 8k mosaic's high byte, JPEG quality 92
  (7.8 MB; the source TIFF is 243 MB of 16-bit samples, and the engine
  samples 8-bit sRGB either way). Same display stretch as the 2k file
  (mean 190.8 against 190.6 in sRGB), so `ALBEDO_SCALE` is unchanged.
- `moon_elev_5760x2880_i16.raw` — the full LOLA grid, 16 px/degree
  (about 1.9 km/px at the equator), int16 little-endian half-metres,
  equirectangular (lon -180..180, lat 90..-90), 33.2 MB.

Together 41 MB. The next elevation tier, `ldem_64`, is 531 MB as a source
and would still be 133 MB halved to 32 px/degree, so it waits for a tiled
or compressed path; plain gzip of the 16 px/degree grid only reaches
30 MB, not worth a bespoke format yet.

Two windows of finer data stand over Copernicus and SLIM's landing site:

- `sldem_copernicus_2048_i16.raw` — SLDEM2015 at 512 px/degree (about
  59 m/px), 4 x 4 degrees centred on Copernicus (lon -22.10..-18.10,
  lat 7.60..11.60), int16 half-metres, 8.4 MB. SLDEM2015 is LOLA
  co-registered with Kaguya Terrain Camera stereo (Barker et al. 2016,
  Icarus 273), covering +/-60 degrees latitude at a typical vertical
  accuracy of 3-4 m, heights rel. to the same 1737.4 km sphere. Taken
  from the PDS LOLA node tile `SLDEM2015_512_00N_30N_315_360_FLOAT`
  (1.42 GB of float32 for 30 x 45 degrees) by HTTP range requests for
  just this window. Credit: NASA LOLA team and JAXA SELENE/Kaguya team;
  public domain via PDS/USGS, cite Barker et al. Inside the window the
  refine pull towards measured elevation continues past level 10
  instead of stopping there, fading to the global grid over the outer
  0.12 degrees. The raw window also carries 30 single-pixel outliers
  standing more than 30 m off their 3 x 3 median (18 spikes, 12 pits;
  the worst are +883 m and +694 m on the east inner wall, which drew
  as black fins on the slope). Those 30 pixels are replaced by their
  median before anything else; nothing else is touched, and at that
  threshold every outlier is isolated, so no real crater rim is
  clipped. Two softenings then keep the data's own artefacts from
  reading as ground: the stored tile is smoothed with a Gaussian of
  sigma 0.5 px (0.8 px was tried first and read too bland on the
  card, some of the lines being real slump gullies), and at level 13, whose 32 m cells oversample the
  59 m pixels, the pull is half strength (`TILE_FINE_PULL` in
  refine.wgsl). The raw tile shows the stereo DEM's facet edges and
  north-south along-track streaks (one-pixel grooves running up to
  about 2 km), and a full pull at level 13 turned the bilinear
  creases into ridges that the shadows deepened into lines down the
  slopes. Barker et al. put the effective resolution at 60-100 m, so
  the smoothing matches the data to its real strength rather than
  discarding measured ground; small craters near 100 m across are a
  little softer for it. Below 59 m the detail is still invented
  regolith. The crater floor reads -3495 m here against -3381 m on the
  16 px/degree grid, and the terraces and central peaks are in the data
  rather than the noise. Global coverage at this tier is 32 such
  segment files (about 45 GB float, 23 GB as half-metres) before any
  streaming design; see the log.

- `sldem_slim_2048_i16.raw` — the same SLDEM2015 tier, 4 x 4 degrees
  centred near SLIM's landing site (lon 23.252..27.252,
  lat -15.316..-11.316), int16 half-metres, 8.4 MB, cut from the PDS
  LOLA node the same way. It gets the same treatment as the Copernicus
  window, for the same reasons: 56 single-pixel outliers more than 30 m
  off their 3 x 3 median (25 spikes, 31 pits, the worst +492 m and
  -450 m) are replaced by their median, then a Gaussian smoothing of
  sigma 0.5 px. At the landing site the window reads -912.4 m, where
  LRO puts the lander at -912 m and the 16 px/degree grid read
  -1019 m; the slope there falls to the south at about 7 degrees
  (0.13 of rise to the north over a 100 m baseline, next to none to
  the east). Shioli crater itself is under the data's strength: at
  59 m/px it does not close into a hollow in the hillshade.

Staging, hashes, landmark checks and the conversion script live outside the
repo in `../mote-moon-data/` (`README.md`, `convert_moon_data.py`). To redo
the files: download `ldem_16_uint.tif` from the SVS page and run that script
to get `out/moon_elev_5760x2880_i16.raw` as it stands; download
`lroc_color_16bit_srgb_8k.tif`, keep the high byte of each sample, and save
as JPEG quality 92.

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
  elevation (r16sint, binding 11, bilinear by hand), the two SLDEM2015
  windows (r16sint, bindings 14-15, bounds in a small table so a
  streamed set can take their place) and the LROC colour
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
  Copernicus, and a "Go to SLIM" control (Y). `index.html` — data credit
  on the start screen.
- `src/shaders/slim.wgsl` — new. SLIM as a signed-distance shape at its
  landing site, unioned into the field in `refine.wgsl` and painted in
  `skin.wgsl`. See the SLIM section above.

## SLIM

JAXA's SLIM lander stands where it landed, at true scale. Press Y (or the
"Go to SLIM" panel button) to fly to it; from orbit a 2.7 m lander is
honestly invisible, which is the point of true scale. So a pillar of
light stands over the site instead: 25 m wide at the ground and some
350 km tall, fading with height so it can be picked out from orbit,
in a blue the Moon does not make. It is a virtual marker and nothing
more. It is not in the density field, casts no shadow, and the walker
never meets it; each pixel adds its glow behind whatever ground it
already shows, so hills hide it as they should. It fades in between
30 m and 90 m from the site, so the close view of the lander is the
real one. From the start above Copernicus it cannot be seen at all:
the site is some 50 degrees round the Moon, past the limb, and a
pillar would need to stand near 1000 km tall to peek over.
The panel switch "SLIM beacon" (Q, or `mote.beacon(false)`) turns it
off; it is on by default.

- Place: 13.3160 S, 25.2510 E by Shioli crater, the landing site estimated
  by the NASA LRO team and published by JAXA. It sits on the measured
  slope: the SLDEM2015 window reads -912.4 m there, against LRO's
  -912 m, where the 1.9 km LOLA grid read -1019 m and smoothed the
  crater slope away. Before the window, the field round the site was
  blended to a level pad at the grid height, and the blend had to start
  coarse and wide (level 10, three cells out, 768 m there) or the pad
  sat in a pit under the coarse field's slope, some 100 m of crater
  side standing as a wall and a ceiling over it, whose shadow in the
  sun charts put the whole site in the dark at a sun 75 degrees up.
  Now the measured pull brings every level to level 13 towards the
  window's slope, coarse bricks included, so the charts and the eye
  see the same ground and the sky is open without the wide clearing.
  What remains is small: within 6 m the field is blended to the
  measured slope itself (a plane rising 0.13 to the north, gone by
  16 m, fine levels only), so the octave below the data and any
  swallowed stone cannot bury the lander, the stone rule keeps standing
  stones out of a 24 m disc, and a share of the regolith roughness is
  returned inside the clearing, scaled to a quarter under the lander
  so it neither floats nor sinks. The slope is real; only the last few
  metres of invented detail are taken out. The leap there also pins
  the eye to its viewpoint until the visitor asks to move. The walker's
  probes, answered from coarse bricks whose smoothed slope once lay
  some 100 m from the drawn ground here, threw the eye 114 m up in a
  frame; a timed reprieve only postponed it, and ending the hold when
  the probes sounded plausible was no better, since a coarse answer can
  sound plausible for a frame and the next one resumes the rate-limited
  push along the coarse slope, into the drawn ground, until the picture
  goes black. So the probes report but do not move the eye at all after
  the leap; looking round keeps the hold, a movement key ends it, and
  near the viewpoint the push out of rock may not take the eye below
  the height it was put at. A claim that the eye is more than 8 m
  inside rock is not believed at all, wherever it comes from: finer
  ground can grow round an eye by a boulder's worth, not by a crater
  slope. While such a claim stands, the eye may fly level or up but
  not down into ground it knows nothing of. The push out of rock stays
  rate limited for the claims that are believed.
- Shape: about 2.7 m wide, 1.7 m thick, 2.4 m tall (JAXA), as a gold-foil
  box with the dark solar panel on its west face, two engine bells on top,
  legs, a dish and a camera box. It is a signed-distance shape unioned
  into the density field from level 17 (2 m cells) on, like a swallowed
  stone, so light, shadow and the walker's feet treat it as ground.
- Attitude: an approximation of the published final state, almost
  vertical with the main engines up and the solar panel facing west, nose
  down after the two-step landing went over too far. Here that is a
  14 degree lean with the panel west. The exact lean and heading are not
  published to the degree, and the LEV-2 SORA-Q photograph is the ground
  truth this is judged against, not matched to.
- SORA-Q (LEV-2) stands 5 m south-west of the lander, facing it, at
  true scale: an 80 mm ball opened into two wheel shells with a camera
  head and a tail stabiliser, about 228 g, by JAXA, TOMY, Sony and
  Doshisha University. One of its returned images was taken about
  5.08 m from SLIM (JAXA's later analysis); its exact resting place is
  not published, so the spot is an estimate on the photograph's side,
  while the size is the real one. From the SLIM viewpoint it is a
  point; press 4 (or "Go to SORA-Q") to put the eye about 2 m behind it,
  with the rover low in frame and SLIM whole beyond. Key 5 ("SORA-Q view") puts the eye just behind its camera, 22 cm over the slope (at the real 5 cm the nearest splats fill the picture), looking up at SLIM as in the published photograph; the framing is matched to that photograph from the estimated spot, not measured, and the light is the same local morning as the SLIM viewpoint. It is unioned into the field only
  from level 22 (6 cm cells), or a coarser field would swell an
  80 mm rover to a boulder.
- Sources: JAXA SLIM project page
  (https://www.isas.jaxa.jp/missions/spacecraft/past/slim.html), JAXA
  landing results briefing of 2024-01-25
  (https://www.jaxa.jp/projects/files/youtube/ml_slim_lev1_lev2/jaxa_doc01_20240125-a.pdf),
  and the SLIM project review briefing of 2024-12-26 for dimensions and
  the LRO site estimate.

## Limits, honestly

- Resolution: 8k colour (about 1.3 km/px) and 16 px/degree elevation
  (about 1.9 km/px), except the SLDEM2015 windows over Copernicus and
  SLIM's landing site at 512 px/degree (about 59 m/px). Elsewhere
  craters smaller than a couple of kilometres are procedural, not real;
  inside the windows, detail
  below about 59 m still is. The refine correction still runs down to level 10
  (256 m cells), well past the data scale, because each level may only
  move the surface a bounded step and the spline needs the levels to
  converge; finer data just means the coarse levels start closer.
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
  `STONE_DENSITY` 0.08 of the Earth share, and after SLIM was seen standing
  on its pad with a pebble bed beyond it, cut a third time to 0.03, with
  both ends thinned further: the large classes (over about a metre) keep
  about a third of their share and the small ones (under about 9 cm) a
  half. By the coverage arithmetic in `stones.wgsl` (`COVERS` 0.16 a class
  if every place is taken) the classes together covered a quarter or more
  of the ground at 0.45 and about 3.4 percent at 0.08 (4.7 where rocky),
  where Apollo photographs show powder with rocks covering a percent or
  two. At 0.03 with the thinning the model gives about 1.2 percent in all,
  0.65 of it in stones over about 9 cm, about 1.6 percent where the ground
  is rocky, and up to twice that in the rocky patches the patch noise makes,
  so ejecta ground stays rockier than the plains. Stones are also blockier
  (power 3.2 to 4.8), flatter, mostly sunk so a cap shows, and coloured
  mostly by the local ground, so they read by shape and shadow. With the
  stones sparse the ground then read smooth as a snowfield, where the
  SORA-Q photograph of SLIM shows cloddy regolith in the foreground and a
  smooth slope behind, so the fine procedural octave was steepened as its
  waves shrink (level 22, 50 cm waves standing about 4 cm proud; level 24,
  about 1 cm over 12 cm) with more ridge in it, and the colour grain
  strengthened (0.45 to 0.80 in steps), then pulled back to 0.38 with
  the sub-metre waves tapered, after the full-strength fine waves
  aliased against the splat lattice into regular dark dots in rows
  within a couple of metres of the eye. The SLIM clearing blend returns a share
  of that roughness inside the clearing, scaled to a quarter under the
  lander so it neither floats nor sinks. That tuning is itself not yet seen; it was
  worked out from the map's numbers, the coverage arithmetic and the tone
  curve.

## Next steps

1. Look at the tuned ground and orbit views; adjust `ALBEDO_SCALE`, the orbit exposure gain, or `STONE_DENSITY` if they overshoot.
2. Higher tiers: stream SLDEM2015 windows round the eye (the bounds are
   already a table in moon-elev.wgsl; see the log for the design),
   `ldem_64` elevation (64 px/degree, needs tiling or compression
   first), 16k colour from the same kit, and JAXA Kaguya Multiband
   Imager colour at about 59 m/px (credit ©JAXA/SELENE).
3. Local hero tiles: LROC NAC and Kaguya Terrain Camera over Apollo sites.
4. Polar mosaics to replace the filled caps.
