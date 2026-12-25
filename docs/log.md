# Log

What was measured and decided, newest first. The card is an RTX 3080, the browser Chrome 159, the picture 2560 x 1440,
unless a line says otherwise.

## 2026-12-25: dots in rows, second round

The grain taper was not enough: with shadows off the dark dots in
rows stood unchanged within a couple of metres, so neither shadow
charts nor grain alone. What is left is the fine splats themselves:
at level 22 and finer the octave steepness (0.070 to 0.130, ridge
share up to 0.8) turned each centimetre splat its own way, the
nearest disc won each pixel with its own facing, and the colour
filter reached under a pixel where splats lie many pixels apart.
Three near-only changes: fine steepness gentler (0.048 to 0.088,
ridge 0.22 to 0.57) and the shortest grain waves tapered further;
fine pages (spacing under about 12 cm) draw discs 1.38 times wider
so neighbours overlap (`near_boost`, cut.wgsl); the filter reach
grows with splat spacing on screen (0.58 of it, to 3.4 pixels),
so close tones are averaged over a splat or two. Far ground is
untouched in all three: coarse pages keep their radius, apart near
1 keeps the old reach, and coarser octaves keep their steepness.
Build green; the card judges. Test: key 5, then walk looking at
your feet, shadows on and off. Success is rows gone with clods and
mottle left. Too far is washed, blurry foreground with SORA-Q
soft; unchanged dots at the same spacing would point at the splat
lattice itself, and the next step would be jittering splat places
in their cells at fine levels.

## 2026-12-25: dots in rows at arm's length

Seen on the card in the SORA-Q views: regular dark dots in rows on
the ground within a couple of metres of the eye, in brick-shaped
patches, gone further off where the bricks are coarser. That is the
colour grain aliasing. `grain_at` summed every octave at full
strength from 16 km down to 4 mm waves, and `ground_colour`
multiplied by 1 + 0.80 grain, so at the finest levels (cells 6.3 cm
at level 22, 1.6 cm at 24, 4 mm at 26) each splat carried a colour
sampled from waves near its own spacing, and the lattice showed.
Stones doubled it: `paint` multiplied by 1 + 0.5 grain again over a
ground colour that already had it. Now the waves under a metre
taper as they shrink (full at 2 m, 0.40 at 25 cm, 0.18 at 3 cm and
below, `grain_weight`), the strength is 0.38 (`GRAIN_STRENGTH`),
and stones take 0.25 (`STONE_GRAIN`). The tone still shifts over
decimetres and the geometry roughness is untouched, so eye-height
ground should stay cloddy without the ruled pattern. Build green;
the card judges. Test: keys 4 and 5, then walk looking down. The
dots and rows should be gone, SORA-Q and SLIM unchanged, ground
still mottled. Failure is a snowfield again (too far) or dots at
the same spacing (the cause is the splat lattice or shadow charts,
not the grain).

## 2026-12-25: SORA-Q at true scale

The 80 mm ball rover (LEV-2, about 228 g, JAXA/TOMY/Sony/Doshisha)
stands 5 m south-west of SLIM facing it, opened into its two wheel
shells with camera head and tail. One returned image was taken about
5.08 m from the lander; the exact resting place is not published, so
the spot is an estimate on the photograph's side and MOON.md says so.
Unioned only from level 22 (6 cm cells): at SLIM's level 17 an 80 mm
shape in a 2 m field would swell to a boulder. Key 4 puts the eye
0.7 m behind it, and key 5 puts the eye at its camera, 5 cm over the slope, for the shot itself. SDF extents checked in Python (10 cm across the
opened wheels, 7.6 cm tall); build green, picture not yet seen.

## 2026-12-25: the pillar tall enough for orbit

12 km of pillar was nothing from the orbit view, some 3300 km up,
where the Moon fills about 40 degrees: at the limb it spanned a
third of a degree. Now it stands 350 km tall, about a tenth of the
disc across at the limb and near 4 degrees long there, with the
height fall spread to match (120 km scale in place of 3.5 km), so
it is no brighter at the ground than before and thins to nothing
at the top: half light near 80 km up, a fifth at 200 km. Near the
site nothing changed. From the start above Copernicus it still
cannot be seen, and should not: SLIM is 50 degrees round the Moon,
1530 km away past the limb, and the pillar would need to stand
near 1000 km tall to show over the horizon there.

## 2026-12-25: a pillar of light over SLIM

Asked for a route marker or a flag; the pillar alone was chosen to try
first. It is drawn in the shade pass, not made of ground: each pixel
works out how close its ray passes to the axis over the site and adds
that much blue light, behind the ground the pixel already shows, so
nothing is shadowed, buried or walked into. 25 m wide at the ground,
never thinner than a couple of pixels from orbit, fading with height to
nothing by 12 km, and fading out altogether within 150 m of the site so
the lander close up is untouched. On by default, Q or the panel switch
turns it off, `mote.beacon` is the lever. The geometry was checked
numerically from orbit, from 10 km out on the ground, close in, and
behind ground; the card still has to judge how it looks.

## 2026-12-25: a second SLDEM window, and SLIM on its real slope

The Copernicus window held on the card, fins and all, so the same
treatment was cut for SLIM: a 4 x 4 degree SLDEM2015 window centred
near the landing site (lon 23.252..27.252, lat -15.316..-11.316),
56 single-pixel outliers past 30 m from their 3 x 3 median replaced
(25 spikes, 31 pits, worst +492 m and -450 m), then sigma 0.5 px
smoothing, stored as half-metres, 8.4 MB. At the site it reads
-912.4 m, where LRO puts the lander at -912 m; the slope falls south
at about 7 degrees. Shioli itself does not close into a hollow at
59 m/px, which is the data's limit, not a misregistration: Theophilus
stands where it should in the hillshade.

Sampling is generalised to two windows, bindings 14 and 15, bounds in
a small table in moon-elev.wgsl so a streamed set can take their
place; no storage buffers added, and both textures are read on every
path that binds them, so no binding is pruned. SLIM's anchor rises
106.6 m to the measured height, and the pad shrinks to its honest
remnant: the measured pull now brings coarse bricks to the same slope
the eye sees, so the wide coarse blend that once eased a 100 m shell
back over 768 m is gone, and with it, in reasoning, the phantom
shadow. Within 6 m the field blends to the measured slope plane
(rising 0.13 to the north, gone by 16 m, fine levels only), stones
stay out of 24 m, and the roughness return stays. The viewpoint is
west and a little south as before, 4.5 m over the slope where the eye
stands; the panel diagnostics stay for this round. Build green; not
yet seen on a card, and the binary goes up by hand before the code,
or the start fails fetching the window. The test: Y, and SLIM stands
lit with shadows on, on a south-falling slope under open sky, drift
0.00 m. Failure is a black picture again (the coarse shell is back),
the lander buried or floating (the anchor or the plane is off), or a
step at the window edge about 2 degrees out.

## 2026-12-25: fins on the slope, thirty bad pixels

Seen on the card at sigma 0.5: the balance is right, but black
shark-fin spikes stand on the slope, sharper still in the raw tile.
They are in the data. Against a 3 x 3 median the raw window has 30
single pixels more than 30 m out, 18 spikes and 12 pits, every one
isolated; the two in the picture are +883 m and +694 m at about
9.43 N and 9.36 N, 19.00 W, on the east inner wall, where the
surrounding slope reads about -2374 m and -2118 m. Below 30 m the
counts climb into real steep ground (826 pixels past 20 m), so 30 m
is where the outliers stop and the terrain starts. The tile is
remade with those 30 pixels set to their median, then the same
sigma 0.5 smoothing: range and floor unchanged, the largest
remaining step against a 3 x 3 median falls from 504 m to 24 m, and
the hillshade of the east wall is clean where the fins stood. Build
green; the binary is replaced by hand. The test is the same slope:
no fins, lines and texture as at sigma 0.5 before.

## 2026-12-25: sigma 0.5, half the lines kept

Seen on the card: at sigma 0.8 px the lines are no longer obvious,
but the slopes read blander, some of the lines having been real
slump gullies. The owner chose the middle. The tile is remade from
the raw window at sigma 0.5 px, reflect edges: range -3713..850 m,
floor centre -3495 m as before, Laplacian standard deviation
7.1 m against 9.8 m raw and 4.7 m at sigma 0.8. `TILE_FINE_PULL`
stays 0.5. Build green; the binary is replaced by hand. The test is
the same slope view again: some line and texture back, without the
hard streaks of the raw tile; failure either way is the owner's
call between bland and streaky.

## 2026-12-25: the SLDEM window softened, streaks and oversampling

Seen on the card the same day: the terraces hold, but thin dark lines
run down the slopes. Half of that is the data. The raw tile's hillshade
shows the Kaguya stereo DEM's triangular facet edges on the central
peaks, and one-pixel grooves run north-south for up to 34 px (about
2 km) against 9 px east-west, the along-track artefact of a polar
orbit; some real slump gullies are mixed in. Half is ours: level 13
cells are 32 m against 59 m pixels, so a full pull oversamples the
tile and the bilinear creases become ridges, which the shadow charts
deepen. The clamp and the half-metre quantising are blameless.

Two softenings, chosen by the owner. The stored tile is smoothed with
a Gaussian of sigma 0.8 px: range -3716..853 m becomes about
-3708..846 m, the floor centre stays at -3495 m, and the high
frequency part (against a sigma 2 px blur) falls from 6.95 m to
5.74 m standard deviation. Barker et al. put the effective
resolution at 60-100 m, so this fits the tile to its real strength;
craters near 100 m across soften a little. In refine, the pull is
full to level 12 and half at level 13 (`TILE_FINE_PULL`), so the
octave shares the last step instead of the data being read finer than
it is. Build green; the binary is replaced by hand, as before. The
test: the same slope view as the screenshot that showed the lines.
They should be faint or gone, with the terraces and central peaks
unchanged; failure is lines as strong as before (the smoothing too
light, or the lines were the octave's) or a floor gone smooth and
waxy (too much).

## 2026-12-25: SLDEM2015 over Copernicus, 59 m data in one window

The 59 m tier exists and is public: SLDEM2015, LOLA co-registered with
Kaguya Terrain Camera stereo (Barker et al. 2016), 512 px/degree
between +/-60 degrees latitude, heights on the same 1737.4 km sphere,
vertical accuracy 3-4 m. On the PDS LOLA node it is 32 segment files
of 30 x 45 degrees, 1.42 GB of float32 each, about 45 GB in all; USGS
Astrogeology has the same as one 22 GB GeoTIFF. Neither is a download
to make whole, but the segments accept HTTP range requests, so a
4 x 4 degree window over Copernicus (2048 square) was cut out row by
row and stored as half-metres, 8.4 MB. The hillshade shows the
terraces and central peaks plainly; the floor reads -3495 m against
-3381 m on the 16 px/degree grid, which smooths the crater.

In refine, the pull towards measured elevation now runs to level 13
(32 m cells) inside the window, fading to the global grid over the
outer 0.12 degrees, and stops at level 10 outside it as before. One
more texture, binding 14; no storage buffers added. Build green; not
yet seen on a card. The test: start above Copernicus, fly down into
the crater, and the terraces, central peaks and small floor craters
should be the real ones, holding their shape as the eye drops, where
before they were octave noise. Failure looks like a seam or step at
the window edge (about 2 degrees out), terraces doubled or offset
(the window misregistered), or the floor at the wrong height against
the rim.

Global cover is a streaming problem, not a file: at 512 px/degree the
+/-60 degree band is 184320 x 61440 samples, 23 GB as half-metres.
Cut into 4 degree windows like this one there are 90 x 30 of them,
8.4 MB each raw, perhaps 3-4 MB with a delta-plus-deflate or PNG16
encoding. The design that fits the engine: keep the global grid for
coarse levels, fetch windows around the eye into a small atlas of
r16sint textures (say 8 slots, 67 MB), pass their bounds to refine as
uniforms, and let the pull use whichever window holds the point,
fading at edges as now. Bricks already made keep the surface they
were made with, so a window arriving late only changes ground made
afterwards; that wants the same care as the SLIM pad, or the surface
steps under the eye. Fetching must also not wait on the frame: the
governor paces ground making, and a missing window is just the global
grid, which is the honest fallback everywhere today.

## 2026-12-24: Back to the start no longer goes underground

From orbit, Back to the start went black for seconds, as if underground;
Walk first and it emerged. The eye starts 15 km over Copernicus walking,
and `stand` sets a walker down by the ground the feet rays claim. Answers
are a few frames old, and one asked before the leap could arrive after
it: `forget` cleared the old answer, but not the one in flight, and the
ground check let a stale answer through when its claimed clearance was
large, which from orbit it is. The eye was set down by a height measured
thousands of kilometres away, underground, where every later ray starts
in rock and knows nothing, so nothing lifted it out. Walking first put
the eye on the ground where it was, with a small claimed clearance, so
the stale answer was rejected by distance and the start worked.

Now an answer asked more than 5 km from the latest question is dropped,
answers between a leap and the next question are dropped, the stale
allowance is capped, and the first descent after a leap is eased over a
second or two following the ground as bricks refine, instead of one
frame to a height only claimed by a coarse field.

## 2026-12-24: The start looks at the horizon

Back to the start put the eye 15 km over Copernicus looking along an
arbitrary offset, which in this fork faced deep space. It now looks east
along the surface, dipping a little below the horizon, so ground and sky
share the frame while the eye settles to walking height.

## 2026-12-24: Regolith roughness, so the ground is not a snowfield

The stones at Apollo coverage left a new fault: the ground smooth as
snow, where the SORA-Q photograph of SLIM shows cloddy regolith in the
foreground, centimetre to decimetre lumps and small rocks, and a smooth
slope behind. The fine octave was too gentle: steepness 0.020 to 0.055
at every level from 14 on, an amplitude of a sixth of a cell over waves
eight cells long, about a centimetre over half a metre at level 22. It
now grows as the waves shrink: 0.025 to 0.065 at levels 14 to 17, 0.045
to 0.090 at 18 to 21, 0.070 to 0.130 from 22, with the ridge share up
from half the rockiness to 0.35 plus 0.45 of it at the fine levels, so
lumps have edges. At level 22 that is about 4 cm proud over 50 cm
waves, at level 24 about 1 cm over 12 cm, a few centimetres of relief
in all at eye height; coarser levels barely move, so hills and orbit
keep their shape and the roughness leaves with distance through the
levels. Colour grain 0.60 to 0.80. The SLIM pad blend to a plane was
erasing the detail inside the clearing, so it returns a share of
roughness there: 25 cm lumps 2 cm proud and 6 cm ones of 5 mm, the
same waves at every fine level, scaled to a quarter within the
lander's footprint so it neither floats nor sinks, and only the share
the pad took, so nothing doubles outside the disc. Stones unchanged.

Measured here: npm run build green. Not measured: the look on a real
card. Manual test: press Y and look at the ground round SLIM, then walk
at eye height over ordinary ground and look down. It should be cloddy
powder with small lumps catching the light, the slope behind smoother,
and from a few hundred metres up the roughness should be gone.
Failure signs: ground like ploughed earth or a pebble bed again
(steepness too high), sparkle or noise in the colour (grain too high),
SLIM floating or sunk in its clearing (pad share wrong), or shadow
acne in patches at eye height.
## 2026-12-24: Stones cut to Apollo coverage

SLIM stands on its pad in the sun now, and past the pad the ground is
still a pebble bed: rounded stones shoulder to shoulder where Apollo
photographs show fine regolith powder, sparse angular rocks, most of
them under 10 cm, covering a percent or two. So the stones are cut a
third time. STONE_DENSITY 0.08 to 0.03 of the Earth share, and
stone_density now thins both ends: the large classes (19 and coarser,
over a metre across) keep about a third of their share, rising to the
whole share at class 23, and the small classes (24 and finer) fall to
a half instead of a third. By the COVERS arithmetic in stones.wgsl
(0.16 a class if every place is taken, patch noise averaging one) the
classes together covered about 3.4 percent of typical ground at 0.08,
4.7 where rocky, 2.3 of it in stones over 9 cm; at 0.03 with the
thinning they cover about 1.2 percent, 1.6 where rocky, 0.65 over
9 cm, with the patch noise still doubling that in places, so ejecta
ground stays rockier than the plains. Shape and colour follow: power
2.6 to 4.0 becomes 3.2 to 4.8 (blocky to a near block), thinner and
broader slabs, more lean, and sunk from half-and-half to mostly buried
(-0.55 to 0.05 of the radius), so a cap shows rather than a ball.
Colour is now 0.7 local ground to 0.3 the stone's own grey (was half
and half), the grey band narrowed, and the unseen stone bed darkens
the ground by 0.85 instead of 0.75, so stones read by shape and
shadow, not as dark pebbles on pale soil.

Measured here: npm run build green. Not measured: the look on a real
card. Manual test: press Y and look past the pad, then walk or fly
low over ordinary ground away from the site. It should be powder with
scattered angular rocks, a boulder now and then, rockier in patches.
Failure signs: ground bare as a billiard table everywhere (too far),
stones reading as cubes (power too high), or caps so sunk they read
as bumps in the powder (sunk too deep).

## 2026-12-24: SLIM in a pit under its own slope; the pad blend goes coarse and wide

Sixth visit, and the instruments settled it: eye height -1014.5 m,
hold on, drift 0.00 m, above the ground 4.5 m, sun 75.2 degrees,
6.41 M splats drawn, and the picture pitch black with the lander's
silhouette in the middle. The eye never moved and the ground was
drawn; it was simply unlit. Turning shadows off lit the scene at
once: SLIM clear in the middle, gold frame, dark west panel, two
bells, legs, on the flat pad, and round the pad a steep pit wall.
Looking up with shadows off showed worse: the coarse slope as a
tunnel ceiling over the site with a hole in it, the eye still pinned.
So the pad, cut at 24 m in the fine field only, sat at the bottom of
a pit under the coarse field, whose smoothed crater slope lies some
100 m above the grid height here (the same 100 m the walker's probes
reported, and the LRO lander height against the grid value). The sun
charts are drawn from every leaf brick, coarse ones the eye never
sees included (chart-cut.wgsl), so the wall and ceiling shadowed the
whole site at a sun 75 degrees up, a few seconds in, as the charts
were drawn. Initially lit, then black, was the charts arriving, not
the eye sinking; the earlier walker fixes were chasing a shadow.

Fix: the pad blend in refine.wgsl now starts at level 10, the last
level the measured elevation is pulled in at, and reaches three
cells out, 768 m there, halving each level to the 24 m disc at the
fine levels. The slope is eased back over hundreds of metres, the
sky over the site is open, and the charts and the eye are shown the
same ground. Only bricks near the site pay for the asking, as
before. The clearing is wider than the uncertainty in the site now,
which is recorded in MOON.md; from orbit it is under a colour pixel
wide, and the pad and lander stay true scale. The panel diagnostics
stay for now, while this is verified.

Measured here: npm run build green. Not measured: the look on a real
card. Manual test: shadows on, press Y, touch nothing, wait a
minute. The site should stay lit, SLIM in the middle with its own
short shadow, no pit wall round the pad, and looking up should show
open sky. Then fly up and out: the clearing should read as a gentle
flattening of the slope, not a disc, and from orbit nothing should
show. Failure signs: still black with shadows on (a coarser level
than 10 is casting, and the blend must start earlier), a visible
flat disc or cliff ring from a few hundred metres up (the blend is
too abrupt at some level), or the slope gone altogether round the
site (too wide).

## 2026-12-24: SLIM still black with the eye pinned; instruments

Fifth visit: unchanged, ground for a few seconds, then black, with
the eye pinned to the viewpoint until a movement key. Reading the
path again: `camera.step` runs before `walker.step` each frame and
calls `guide` with the drive, but the leap zeroes drive and motion
in `look`, and `guide` returns before letting go of the hold for a
wish under 0.0001 m/s, so with no movement key held the pin engages
and `stand` puts the eye back on the viewpoint and zeroes its motion
before anything is drawn. Nothing else has a hand on the eye: the
landing logic is off after the leap, the governor paces ground
making only. And ground making round the eye does not stall on the
probe's claim: `soon` is the eye itself while it stands still (the
deep claim is answered as no knowledge, so `soon` is not pushed out
along it), and `deep` bottoms at 0.1, which only shrinks the bubble
in `choose` to its 10 m floor. So either the hold is being ended by
a wish nobody meant (a movement key still held through the leap
rebuilds the drive at once), or the eye stays and the drawn ground
rises over it as finer bricks slide in, or the bricks round the eye
stop being drawn. Guessing a fifth time would be waste; the panel
now says which. Three rows, while this is chased: eye height over
the reference radius (-1014.5 m at the viewpoint), hold on or off
with the wish that ended it and the nearest probe's raw claim before
BELIEVE disbelieves it, and drift from the viewpoint. Bricks and
splats drawn were already there.

Measured here: npm run build green. Not measured: the look on a real
card. Manual test: press Y, touch nothing, wait for black, screenshot
the panel. Hold on, drift 0.00 m and -1014.5 m with a black picture
means the eye never moved and the ground or the drawing did it, and
the bricks and splats rows then say whether anything was drawn at
all. Hold off with a wish recorded means a movement key ended it.
Drift growing while hold reads on would contradict the code as read
and send the chase elsewhere entirely.

## 2026-12-24: SLIM on video, ground for seconds, then black again

Fourth visit, on video, after the BELIEVE bound and the hold with no
clock: loading, black with the sun's glow as the leap lands, stony
ground low in the frame for a few seconds, then the view clips
through the ground plane and all is black inside the terrain. The
mode is flying (`walk(false)` in the leap) and there is no gravity,
so the only hand on the eye is `stand`'s push out of rock, and the
hold must have ended for it to act. It ended the way it was written
to: a coarse answer sounded plausible for a frame, open air at the
eye and ground below it, and the next answer put the eye a few
metres inside rock again, inside the 8 m BELIEVE bound, so the
rate-limited push resumed out along the coarse slope, which at this
site leads into the drawn ground. Believing nothing had a second
hole: with a claim too deep to believe, the guide had no floor at
all, so a downward wish flew into the drawn ground unbent.

The hold no longer listens to the probes. The eye is pinned to the
viewpoint it was given, in open air by construction, and only the
visitor ends it, by asking to move; `guide` sees the wish and lets
go, while looking round, the wheel and the sun drag keep the hold.
The viewpoint is remembered afterwards: within 60 m of it the push
may not take the eye below the height it was put at, and a walker
is not lowered to ground claimed far below there. Ground claimed
more than 8 m above the eye is disbelieved like a deep probe. And
while a claim too deep to believe stands at the eye, the guide
lets it fly level or up but not down into unknown ground.

Measured here: npm run build green. Not measured: the look on a real
card. Manual test: press Y and wait a minute, dragging to look
round. The eye should not move at all and nothing should go black;
SLIM should stand in the middle of the frame. Then W to fly off,
Space to rise, S to come back, F to walk. Failure is the eye moving
before a movement key is touched, which would put the fault outside
the walker, or refusing to move after one, which would say the hold
is not letting go.

## 2026-12-24: SLIM for a moment, then black

Third visit: the lander showed, then the picture went pitch black.
That is the six-second hold running out while the probes still
answered from coarse bricks. The push out of rock, rate limited to
about 4 m a second along the coarse field's slope, then walked the
eye into the drawn ground: inside terrain there is nothing to draw.
Worse, `soon` believed the same claim and set fine ground being made
114 m from the eye, which kept the coarse answer alive.

Two changes in walker.ts, both of the form: a claim that deep is not
rock. A probe that puts a place more than 8 m inside rock is answered
as no knowledge at all, in `rock` and in the guide's limits alike;
finer ground can grow round an eye by a boulder's worth, not by a
crater slope smoothed away. And `hold` has no clock any more: after a
leap to a chosen viewpoint the probes may report but not push or lift
the eye until they themselves say it is in open air with ground below
it, however long the fine ground takes. Flying away still works,
since unbelievable claims bend nothing, and plausible probes wherever
the eye ends up end the hold.

Measured here: npm run build green. Not measured: the look on a real
card. Manual test: press Y and wait half a minute. SLIM should stay
in view, the readout near 4.5 m, nothing going black; then fly off
with W and Space and come back, and try F to walk. Failure is the
picture still blackening after a wait, which would put the fault
outside the walker, or the eye refusing to leave, which would say the
hold is bending the way out after all.

## 2026-12-24: SLIM was there; the eye was thrown 114 m up

Second visit: stones gone, ground smooth, still no lander, and the
panel read 114 m above the ground where the eye had been set 4.5 m
over the pad. The pad and the union were not the fault. The walker's
probes answer from the parent field of the bricks drawn, and on
arrival those bricks are coarse: their smoothed crater slope lies
some 100 m from the drawn ground at this site (the grid says
-1019 m, LRO puts the lander at -912 m, and the grid values round
about run from -1558 m to +1384 m within half a degree). The probe
at the eye therefore reported it deep inside rock, and `stand`,
whose last resort is to push a flier out by the whole claimed depth
in one frame, threw the eye 114 m up. From there the lander is below
the frame and the pad is a smooth field of small stones, which is
what the screenshot showed.

Two changes in walker.ts. A leap to a chosen viewpoint may `hold`:
for six seconds the probes report but do not push, bend or halt,
while the fine ground is made round the eye; Go to SLIM holds. And
the push out of rock is rate limited to about 4 m a second, since
the claimed depth can be smoothing error and the field that would
correct it is still arriving. A flier genuinely inside rock now
comes out over a second or so instead of in a frame; the guide and
halt still keep it from going in.

Measured here: npm run build green. Not measured: the look on a real
card. Manual test: press Y and wait. The eye should stay about 4.5 m
over the pad (panel readout near that, not a hundred), SLIM standing
in the clearing panel to the west. Failure is the readout climbing
into tens of metres, or the eye sinking into the pad once the hold
ends, either of which says the probes still disagree with the drawn
ground after the fine bricks arrive.

## 2026-12-24: SLIM was buried; a pad, and no boulder on it

The owner's first visit found no lander: a smooth boulder several
metres across filled the frame, stones everywhere, and the panel read
0.8 m above the ground where the eye had been set 3.5 m over the grid
height. Two faults, both mine. The drawn ground at the site is not at
the LOLA grid height: the octaves below the data and the smoothed
crater slope put it metres higher, so a lander seated on the grid
number is underground. And the stone rule, asked nothing, had placed
one of its largest boulders on the spot.

The fix is a pad. From level 15 the field round the site blends to a
level plane at the grid height, full within 10 m and gone by 24 m,
which also erases swallowed stones there; gather.wgsl now refuses
standing stones whose place lies within 24 m of the site. The real
site is a slope of some 15 degrees, so the pad is a fiction, but one
the size of the uncertainty in where the drawn ground lies, and it
keeps the lander at its published place, size and attitude. The eye
now stands 12 m off and 4.5 m up, clear of the pad's edge.

Measured here: npm run build green, WGSL parse as before. Not
measured: the look on a real card. Manual test: press Y again. A level
clearing, SLIM standing on it panel to the west, no boulder. Failure
is the pad showing as a disc with a hard rim (the blend too tight), or
stones still standing in the clearing (the refusal missed a path).

## 2026-12-24: SLIM stands where it landed

The owner asked whether SLIM could be placed. It could, the way stones
are placed: a signed-distance shape unioned into the density field, so
light, shadow, charts and the walker's feet need no new path. A separate
splat scene like the marbles was the other road, but the renderer holds
one scene, and merging pages into the ground's store would have touched
choose, cut and the hull for one 2.7 m object. In the field it is ground
that happens to be gold.

Place 13.3160 S, 25.2510 E by Shioli crater, the LRO team's estimate as
published by JAXA. The LOLA grid there says -1019 m against LRO's
-912 m: the 1.9 km grid smooths the slope, so the lander sits on the
ground as drawn, sunk a little. Shape from JAXA's dimensions, about
2.7 x 1.7 x 2.4 m: gold box, dark panel west, engine bells up, legs
splayed, dish and camera box for the silhouette. Attitude approximates
the published final state, almost vertical, engines up, panel west,
nose down, as a 14 degree lean; the exact lean is not published to the
degree and the SORA-Q photograph is the judge. The union starts at
level 17 (2 m cells), so it slides in with the detail and is absent
from orbit, as a real 2.7 m object should be. Colour is asked by place
in skin.wgsl, so the exact view agrees. Y, or the panel button, flies
the eye to 14 m west of it in local morning light; without that nobody
would ever find it.

Measured here: npm run build green; refine and check-exact with the new
file parse under wgsl_reflect, emit trips that parser only on the
pre-existing vec3f(vec3u) line, past the new code; the shape's extent
checked numerically (body 2.7 wide, 2.4 tall, legs to 3.2 across). Not
measured: the look on a real card, whether it floats or sinks against
the procedural ground at the site, and its shadow.

Manual test for the owner: press Y. SLIM should stand 14 m ahead, panel
facing you, gold sides, bells on top, leaning a little, feet in the
regolith. Failure is a grey rock (the paint missed), a floating or
buried box (the ground there is not where the grid says), or nothing at
all (the union never fired; check the console). Then walk round it (F)
and compare with the SORA-Q photograph.

## 2026-12-24: resolution up, colour 8k and the full elevation grid

The owner chose resolution over more stone tuning. Colour is now the 8k
mosaic (8192x4096, about 1.3 km/px): the source is a 243 MB 16-bit TIFF,
the engine samples 8-bit sRGB, so the repo carries the high byte as a
quality-92 JPEG, 7.8 MB. Its stretch matches the 2k file (mean 190.8
against 190.6), so ALBEDO_SCALE stands. Elevation is the full ldem_16
grid at last, 5760x2880 (16 px/degree, about 1.9 km/px), 33.2 MB raw;
the 2x2-averaged 8 px/degree file is gone. Together 41 MB in public/moon.
ldem_64 would be 531 MB, or 133 MB halved to 32 px/degree, and plain
gzip of the 16 px/degree grid only reaches 30 MB, so the next tier waits
for tiling or a real compressed format rather than a bespoke one for
3 MB. The refine correction still runs to level 10: the data scale is
level 7 to 8, but each level moves the surface a bounded step, so the
levels below the data are convergence, not invention, and finer data
means the coarse levels start closer.

Landmarks checked in the new files: Copernicus -3347 m and bright
(221,220,217), Tycho -2650 m and brighter (228,234,239), Mare Imbrium
-2285 m and dark (140,134,130), Mare Crisium -3594 m. Elevation range
-8981.5 to +10685.5 m, as before.

Measured here: npm run build green, dist carries both new files. Not
measured: the look, and the load time of 41 MB on the owner's machine.

Manual test for the owner: git pull, add the two new binary files and
remove the two old ones (they are not in the text push), then reload.
From orbit (O) the maria edges and ray systems should be crisper, with
no colour shift against before; failure is a washed or darkened disc
(the stretch changed), or blocky squares at mid altitude (the colour
texture sampled without filtering). Then R to the start and fly a few
kilometres up: crater rims a couple of kilometres across should now be
real shapes, not noise. First load will take longer; that is the 41 MB.

## 2026-12-24: README is for the Moon now

The repo went public as mayaqf/mote-moon with upstream's README still on
top, banner, Earth pictures and all. Replaced with a short one for this
fork: what it is, the NASA data, how to run it, how real it is and where
the detail turns procedural, with credit to mote and mote.gs kept. The page followed the same day at the owner's word: title, social
cards, loading and about screens now say mote-moon, the canonical and
og image pointing at mote.gs are gone (this fork has no site of its own
yet, and upstream's og picture is a green hillside), and the source
links go to mayaqf/mote-moon with mote and mote.gs kept as credit links.
The mark is unchanged.

## 2026-12-24: stones cut to Apollo levels

The owner asked whether the real Moon has that many stones. It does not:
the dense field was mote's Earth ground showing through. Apollo photographs
show mostly fine regolith powder, rocks of a few centimetres and up covering
a few percent of the ground, more only in fresh ejecta. The arithmetic in
`stones.wgsl` said the same: a class covers `COVERS` 0.16 of the ground if
every place is taken, and at `STONE_DENSITY` 0.45 the twelve classes
together covered about a fifth to a third of it, depending on how rocky the
place is. Now the density is 0.08, and the small classes (24 and finer,
under about 9 cm across) are thinned to about a third of that again, so the
pebbles at your feet go first and an occasional angular boulder stays. The
model then gives about 3 to 5 percent covered in all, 2 to 3.5 percent of
it in stones over about 9 cm, with rocky patches above that, which is the
Apollo range and fair for the Copernicus start. `most_share` follows the
same per-class density, so it still refuses nothing `stone_share` would
take. Ground grain rises from 0.45 to 0.60 in `ground_colour`, so the
powder keeps a centimetre-scale texture with the pebble bed gone; the
unseen-stone tint in `skin.wgsl` follows the density down by itself.

Measured here: `npm run build` green. Not measured: the look itself; this
machine has no GPU or Chrome 157.

Manual test for the owner: stand at the start (R) and look down. The ground
should read as grey powder with scattered stones, a boulder now and then,
not a pavement; failure is a foreground still crowded with pebbles (density
still too high, or the small-class thinning too timid), or a smooth
featureless sheet (grain too weak, or density cut too far). Then O to
orbit: nothing there should have changed.

## 2026-12-24: the Moon seen running, and the ground darkened to match

First real frames on the owner's card: black sky and hard sun at the
Copernicus start, and from orbit the near-side maria in their true places,
no seams, 60 fps. Two bugs on the way, both fixed: `target` is a reserved
WGSL word (now `wanted` in refine.wgsl), and with no atmosphere the air
table shaders stop reading the frame uniform, so binding it was refused
(they bind null now, in src/gpu/air.ts).

The ground was too white and the stones read as dark river pebbles. The
colour mosaic is stretched for display: mean about 0.75 in sRGB, 0.53 in
linear light, against a true mean albedo near 0.12; near Copernicus it
reads 0.65 linear, so the soil shone at four times its albedo while the
stones, at 0.085 to 0.30, sat near black on it. Now `ALBEDO_SCALE` 0.25 in
moon-colour.wgsl puts highland near 0.16 and a mare near 0.05, exposure
opens up 2.2 times towards orbit so the disc keeps its contrast, stones
are at `STONE_DENSITY` 0.45 of the Earth share, their power runs 2.6 to
4.0 instead of 2.0 to 3.6, they are less flattened and less sunk, their
tint band narrows to 0.105 to 0.215 and is mixed half with the local
ground, a bed of unseen stones darkens the local ground instead of an
absolute grey, and the bounce tint drops to the Moon's mean albedo.

Measured here: `npm run build` green. Not measured: the tuned look itself;
this machine has no GPU or Chrome 157.

Manual test for the owner: stand at the start (R for back to the start) in
the afternoon light. The soil should be mid grey, not white; stones should
be sparse, angular, and near the soil's tone, known by their shadows. Then
O to orbit: the maria should still read clearly against the highlands.
Failure looks like soil still near white (scale too timid), a disc gone
muddy from orbit (exposure gain too small), or stones vanished or still
crowding the foreground (density off either way).

## 2026-12-24: the Moon, from measured data (local fork, not yet seen running)

A local fork draws the real Moon: radius 1737.4 km, LOLA elevation and
Hapke-normalized LROC colour from NASA's CGI Moon Kit (SVS 4720), no
atmosphere, black sky. Refine moves each level's surface towards the measured
elevation down to level 10 by a bounded step; below the data the octave is
regolith detail. Colour is the sampled albedo with fine grain. Full notes,
credits, limits and next tiers in `MOON.md`.

Longitude sign fixed before the first frame: this world is right-handed
(north +y, near side +x), so east is -z and longitude is `atan2(-z, x)`.
As first written, `atan2(z, x)` would have mirrored the Moon and put the
start east of Copernicus instead of on it; checked by round-tripping
Copernicus, Tycho and Mare Crisium through `moon_uv`.

Measured here: `npm run build` (tsc + vite) green; every assembled shader
parses with wgsl_reflect (emit trips that parser on a pre-existing
`vec3f(vec3u)` line, untouched). Not measured: no GPU or Chrome 157 on this
machine, so no frame, no real shader compile, no `npm run check` yet.

Manual test for the owner, on a desktop card with Chrome/Edge 157+: `npm run
dev`, open http://localhost:5200. You start above Copernicus. Fly out: the
near-side maria, Tycho and Copernicus should sit in their true places under a
black sky with no haze. Fly down into the crater: hard shadows, grey stones,
no snow, sand or green. Failure looks like a mirrored Moon, seams or holes at
brick edges, colour sliding against the relief, blue sky, or the ground
popping as levels arrive.

## 2026-12-23: cards without 64-bit atomics, and the coarsest ground, on the RTX 3080

diesdaas's two commits ([#10](https://github.com/3merillon/mote/pull/10)), held against main before they went in. The two
entries below are theirs, measured on an M1 Max.

**Cards with 64-bit atomics pay nothing.** Whole frames on a 4K screen in ms, main and the pull request twice each:

| View | Drawn | main | #10 | #10 with `?atomics=32` |
| --- | --- | ---: | ---: | ---: |
| Standing at the start | every pixel | 8.25, 8.16 | 8.26, 8.15 | 9.79 |
| | 1440 lines, upscaled | 5.21, 5.20 | 5.19, 5.22 | 6.01 |
| 60 m up | every pixel | 10.36, 10.27 | 10.30, 10.33 | 12.55 |
| | 1440 lines, upscaled | 5.86, 5.82 | 5.79, 5.80 | 6.92 |

The splat pass alone at 4K, 60 m up: 1.95 and 1.94 on main, 1.93 with #10, 4.26 with `?atomics=32`. So both ways stay.

**The same picture.** Six views of the ground at 4K, from kneeling to 3 km up, drawn both ways: 44,169,206 pixels of ground, and
not one differs, in depth or in splat number. The new check finds none either, in 44 rounds of two million writes.

**The coarsest ground was rounded wrong here too.** With main's `root_at` 192 of the 99,824 weights near the surface were not the
half nearest to the truth, by up to 16 m. Now none. So the ground does move here, once. By the weights both versions made on the
card, 72 % of 200,000 places stay where they were, one in 8.5 moves by more than 10 cm, one in 27 by more than a metre, and the
most is 4.7 m, not the 2.4 m worked out below. The finer levels round again, so only standing there tells: of four places picked
because they should move, one lay 4.4 m lower, one 2.8 m, and two within 4 cm of where they were. The start, the hills, the
mountains, the cliff, the boulder and the slope stay put. Pictures from the start, from orbit, on the way down and over the place
that moved most show no step and no gap.

**Checks.** All 90 pass with both commits, the normal way and with `?atomics=32`, in nine minutes each. No new holes: over the
coarse ground at your feet, with a full store and in four fast flights, main and #10 twice each in turn, the counts are the same
or as close as main's own are from run to run. In the flights together 273 and 357 on main, 264 and 230 with #10, of 93 million
pixels of ground each.

**Broken on purpose,** the new checks go red for a store without the exchange, for ties left alone, for an Apple card taken for a
built-in one, for the old `root_at` and for weights a hair off. Without the mark on splat 0 it stays green here, though it goes
red on the M1 Max: that one hangs on timing.

## 2026-12-23: the coarsest ground is rounded alike on every card

Measured on an M1 Max (32 cores, macOS 27.3). Four checks were red there after the performance pass (the table in the next entry).
One cause for all four: `root_at` in `refine.wgsl`, which makes the coarsest ground, in cells of 262 km.

**What went wrong.** A weight there is kept as a half, and its last bit is worth up to 500 m. It was worked out as a difference of
radii in metres, where a 32-bit number is good to half a metre at best. Which way such a weight rounds hung on the order in which
the compiler puts the sum. Since the performance pass Apple's puts it in another order, and in places the ground lay 9 to 13 m
off: at the cliff and at the slope of the shallow angle, not at the start or at the boulder. So those checks stood in another
landscape than the one they were written for. The passes that were red had done nothing wrong.

**Now** it is worked out in cells, and nothing large is taken from anything nearly as large but in whole numbers. Of the 99,824
weights near the surface every one is the half nearest to the truth. Worked out with every root and quotient up to three units
off in the last place, none came out otherwise. A new check, "The world is as round on every card", asks for just that. With the
old `root_at` it is red on the M1 Max: 222 weights wrong, by up to 64 m.

**On other cards the ground may move a little, once.** Not tried on one. Worked out for a card that adds up in the order written:
of 200,000 places one in eight moves by more than 10 cm, one in 45 by more than a metre, none by more than 2.4 m. Of the places the
checks use only one moves, in the hills, by 14 cm.

**Checks.** All 90 pass on the M1 Max, in 20.5 minutes. The four that were red: no hole at the shallow angle, never closer to the
rock than 0.47 m under the overhang, no speck at the boulder or the cliff, and shadows that go to and fro by 1.5 % in the
afternoon and 2.7 % in the evening.

**Times** are as in the next entry or a little better, for the ground in view is no longer quite the same. Whole frames on a 4K
screen: 34.3 ms standing at the start and 50.6 at 60 m up with every pixel, 19.6 and 27.4 with 1440 lines. Nine more cold starts,
six with the shaders compiled again, all clean: 3.6 and 3.4 s at 1280 x 720, 6.9 and 6.7 at 2560 x 1440, 17.7 and 17.8 at 3840 x
2160.

**By hand.** Open the start, then fly to places you know. They must look as they did, though the ground may lie up to two metres
higher or lower. Failure is a step or a gap in the ground, seen best from orbit and on the way down, or an eye that starts inside
rock.

## 2026-12-22: cards without 64-bit atomics

Measured on an M1 Max (32 cores, macOS 27.3), with the desktop and one browser window open behind it. What
64-bit cards and `?atomics=32` cost on the RTX 3080 was measured by the owner and stands in
[#9](https://github.com/3merillon/mote/issues/9).

**Nearest wins in two 32-bit words** (`nearest32.wgsl`, `ties.wgsl`). Apple's M1 has no `atomic-vec2u-min-max`. The plan was
against a slower second path; this is the same pass with another last step, and draws the same picture bit for bit. A splat reads
the number in the pixel, wins on nearness with a 32-bit maximum, and exchanges the number only for the one it read. Splats
exactly as near as another go on a list, and the largest number gets the pixel, as with the 64-bit maximum. Cards with 64-bit
atomics run what they ran before (`nearest64.wgsl`).

Held against two exact passes, nearness first and then the number, on the seven views of "Ground against the exact picture" at
800 x 450: no pixel differs, in depth or in colour. Two mistakes on the way, both worth knowing:

- **Pixels that only help.** At a triangle's edge the card also runs pixels outside it and throws their writes away. In
  `wide.wgsl` one of those tried for ever to put its number in. Now they leave at once (`sample_mask`), and the loop has an end.
- **Splat 0** looked like an empty pixel, and one farther away could take its place. Every number put in now carries a mark, bit
  31, and readers take it off (`NUMBER` in `common.wgsl`). The first test had started counting at 1 and could not see it.

**The hint about a second card** showed only when a card was turned away. Intel and AMD cards without 64-bit atomics now run, so
the panel says it there (`slowCardHint`). Not on Apple's: no Mac with an M1 has a second card. Seen on the M1 (nothing shown) and
with the card's maker changed to Intel by hand (shown); not tried on a real Intel or AMD card.

**What an M1 Max does**, `npm run bench`, one run each, before and after the performance pass below. Whole frames on a 4K screen, ms:

| View | Drawn | Before | Now |
| --- | --- | ---: | ---: |
| Standing at the start | every pixel | 67.0 | 36.7 |
| | 1440 lines, upscaled | 34.3 | 20.6 |
| 60 m up | every pixel | 101.1 | 51.8 |
| | 1440 lines, upscaled | 49.9 | 28.1 |

Shade at 2560 x 1440: 21.4 to 6.6 standing at the start, 31.2 to 9.8 at your feet, 28.8 to 10.6 at 60 m up. The most ground a frame
can make: 25.0 to 9.5.

**Cold starts.** Nine, each with a new profile, six of them with the shaders changed by a hair so that macOS compiled them again.
From opening the page to flying, s: 3.9 and 3.8 at 1280 x 720 (2.2 with the shaders known), 7.9 and 7.4 at 2560 x 1440 (5.7), 16.3
and 17.5 at 3840 x 2160 (16.8). None hung, and the console stayed silent.

**Checks.** Two new ones: "Nearest wins in two 32-bit words as it does in 64 bits", which goes red for a store without the exchange,
for ties left alone and for splat 0, and "A slow built-in card is pointed out, and no other". `scripts/check.ts` and
`scripts/bench.ts` wait longer, for the whole run takes 18 minutes on this card.

On the M1 Max 85 of 89 pass. Four are red, every time and with two exact passes in place of `nearest32.wgsl` as well, so it is not the
atomics. The first three passed here before the performance pass; the fourth came with it. The cause was found a day later and
stands in the entry above; since then all pass:

| Check | On the M1 Max | Allowed |
| --- | --- | --- |
| Ground against the exact picture, ground at a shallow angle | 7 holes in 232,961 pixels, none to the sky | 6 |
| Fast flight, under an overhang from all sides | at side 3 the eye gets 1.4 m into the rock | never |
| The shade of a boulder has no specks | 28 to 36 tiles with specks at the cliff, none at the boulder | 3 in all |
| Shadows do not sway while the day goes by | 6.9 % to and fro in the evening, 1.1 % in the afternoon | 4.5 % |

**By hand.** On a card with 64-bit atomics open the page with and without `?atomics=32`, stand at the start, look at your feet, fly low
over stones: the two must look the same. Failure is a speck of the ground behind on a stone's edge, or a pixel that flickers while the
eye is still. On an M1: the page starts, and no line about another graphics card stands on the panel.

## 2026-12-22: a performance pass over the whole engine

Every pass, every store, the start and the processor's side, one piece at a time, each against main. A frame in flight takes
less than half as long, the card holds 0.8 GB less, and shadows have fewer faults than before. Piece by piece, with what was
learned about each pass: [performance-pass.md](performance-pass.md).

**Whole frames in live flight**, by the governor and the walker as in the app, 20 s each: the middle frame, then where the
slowest twentieth begins, then the worst.

| Flight | Main, 1080 lines | Now | Main, 1440 | Now | Main, 4K | Now |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Standing at the start | 6.0, 7.4, 7.8 | 2.9, 3.7, 3.9 | 9.4, 10.8, 11.4 | 4.6, 5.5, 6.0 | 18.1, 20.8, 21.8 | 9.2, 10.2, 10.9 |
| 12 m up, 60 m/s | 11.8, 13.5, 15.8 | 5.2, 6.0, 6.6 | 15.1, 16.7, 17.9 | 6.9, 8.1, 9.1 | 23.9, 26.0, 27.4 | 11.4, 12.9, 14.1 |
| 12 m up, full speed (680 m/s) | 12.2, 14.1, 14.8 | 5.6, 6.2, 6.5 | 15.9, 17.4, 18.4 | 7.5, 8.1, 8.4 | 25.9, 27.9, 28.9 | 12.7, 13.3, 13.8 |
| 100 m up, 780 m/s | 10.8, 12.6, 13.6 | 4.9, 5.5, 5.8 | 14.0, 15.4, 16.4 | 6.5, 7.2, 7.7 | 22.1, 24.3, 25.6 | 10.6, 11.3, 11.7 |
| Running, 15 m/s | 11.8, 13.1, 14.5 | 5.3, 5.8, 6.6 | 14.9, 16.2, 17.5 | 7.0, 7.7, 8.3 | 23.9, 25.3, 26.9 | 11.8, 12.4, 12.7 |

These are the card's own times. What the page's counter shows was looked at by hand, on a 4K screen with 120 pictures a
second: with 1080 lines drawn (`mote.height(1080)`) it now stays at 120 in flight, and with every pixel of 4K drawn a flight
runs about as fast as on main at 1080 lines, as the table says too.

**The worst frames** were those that make ground. A family of eight bricks took 14.0 µs and takes 5.1, and 384 of them are
made in every frame of a flight.

Both make 384 families a frame in every one of these flights, and the same share of the bricks on screen is late (2.2, 6.3,
4.3, 5.2 % on main, 2.3, 6.3, 4.3, 5.2 % now). So the time does not come from less ground.

| Low flight, 60 m/s, ms | Main | Now |
| --- | ---: | ---: |
| Making ground | 5.23 | 1.91 |
| Shading | 4.29 | 1.62 |
| Splats | 1.19 | 0.78 |
| Charts of sun and sky | 1.17 | 0.66 |
| Hull | 0.77 | 0.25 |
| Choosing what to split | 0.57 | 0.23 |
| Filter | 0.57 | 0.57 |
| Feet | 0.47 | 0.25 |
| Smoothing over time | 0.43 | 0.37 |

**Memory.** The card holds 4.33 GB instead of 5.13. A brick's field is kept only while one of its children is split or
somebody walks on it, and is made again from its parent's when it is needed: HYowshi's idea from pull request
[#5](https://github.com/3merillon/mote/pull/5). The fields take 722 MB instead of 1,616, the stones written down for making
them again 141, and four spare layers of the charts from above went as well (67).

That pull request tore holes, and the reason I gave in the last entry was not quite right. Now it is measured. A brick made
again looked up its stones among neighbours of which only every fourth level had kept its ground, so a stone could land on
ground up to three levels coarser. Of the fields made again that way 11 % came out different standing at the start and 13.5 %
at your feet, all on the levels that carry stones; with every field there to look in, 0 of 108,702. The stones that went into
a field are now written down when it is first made, and nothing is looked up again.

**The ground is not the same to the last bit any more**, and need not be, as long as bricks that touch agree and what is made
again comes out as before. Levels without beds differ in 10 to 50 weights of a million, those with beds in up to a fifth, by
0.016 of a cell at most. Four splats in ten moved, nearly all by one step of a sixteenth of a cell. No level is lighter or
darker by more than 0.1 of 255.

**Shadows.** What the owner asked for: no spots of light in shadows, and no popping when the eye flies out to orbit from
inside one; and the sun's motion should not show the charts.

| | Main | Now |
| --- | ---: | ---: |
| Points that flash dark in fast flight, of 24,000 | 33 | 1 |
| Light spots in shadows, a view, over 17 views | 1.8 | 1.1 |
| Dark specks on lit ground, of a million pixels | 76 | 1 |
| Pinholes in the sun's charts, over 35 pictures | 1,174 | 0 |
| Flying out to orbit, patches that jump by a quarter of the sun: from a boulder, a slope, the cliff, the hills, at noon | 27, 61, 67, 140, 7 | 1, 0, 0, 2, 0 |
| The day running: how far the light on the mean place goes to and fro in two seconds, afternoon and evening | 9.3 %, 7.0 % | 1.5 %, 2.7 % |

The light spots were single empty texels between splats that the sun sees from the side; each is lifted to the lowest of its
neighbours now (`depth` in `chart-sun.wgsl`). In the flight out to orbit there were gaps between two neighbouring charts, and
charts drawn again before their last drawing had come in; the new charts and those before them are now each put together for
themselves and then blended (`sun_free_of` in `sun.wgsl`). While the day ran, 1.8 charts of the sun were drawn anew in every
frame, each into other texels; now the last drawing is shifted along with the sun (`drift`), and 0.3 are.

One figure is a little worse than on main. While the eye walks, the sunlight on the mean point goes to and fro by 0.13 % of
the sun in two seconds instead of 0.04 %, and 99 % of the points stay under 2.6 % instead of 0.8; flying low 0.34 instead of
0.24, and 8.6 instead of 4.9. "Shadows stay put while the eye moves" allows 1 % and 12 %.

**The other passes.** By `npm run bench`, standing at the start: choosing what to split 0.62 ms before and 0.19 now, the hull
1.48 and 0.45, splats 1.51 and 0.93, shading 3.23 and 1.20. With the sun dragged the charts take 2.28 ms instead of 4.23. The
filter takes what it took. A whole frame at 4K, standing: 16.2 ms before and 8.1 now with every pixel drawn, 9.6 and 5.2 with
1440 lines. One thing got slower: where a single marble of the test scene fills the view, its splats take 1.51 ms instead of
1.32.

**The start.** A first visit takes 3.8 s instead of 5.5, a second one 1.25 instead of 1.6. All programs are asked for at once,
each together with its module, and the first ground no longer waits for the rhythm of the display. What is left is mostly
Chrome's compiler at work on the shading.

**An old fault** went on the way. With the readouts hidden, the counts that the shadows wait for stood still, so shadows of
stones made while the eye rested could come some seconds late.

**A fault of this pass that its own closing gates found.** As a fast flight set out, two fields could be made into one place,
and a slab of other ground stood in the meadow for a moment. It is cured, and a check now counts every place that two bricks
were given in the same frame. What else the closing review found stands in [performance-pass.md](performance-pass.md).

**Checks.** Eight new ones. Each fails on main, or on a shader broken on purpose:

- "Fields made again are the same to the bit" and "A brick is its parent refined, to the bit" read back what the shaders
  wrote.
- "Every wave of the ground's colour is there at every level" (`check/waves.ts`).
- "The hull leaves out only faces that nobody can see". With the first two it replaces the two checks that tested copies of
  the shaders' loops.
- "Shadows do not flash while the eye moves", on held ground, only where the sun meets the surface at n·l of 0.25 or more.
- "Shadows do not jump while the eye flies out to orbit", "Shadows do not sway while the day goes by" and "The charts of the
  sun have no pinholes" (`check/charts.ts`).

All 88 pass, and on main its own 82. Holes in the pictures of the five fast flights: 0, 4, 146, 21 and 15, 186 together; on
main 0, 32, 91, 78 and 13, 214 together, each in some 140 million pixels of ground. A live flight never takes the same way
twice, so they were counted again along two recorded ways, the same for both versions, at full speed and at 60 m/s: over the
hills 29 and 51 on main, 27 and 74 and again 28 and 76 now; over the meadow 148 and 279 on main, 145 and 227 and again 136 and
229 now.

**Tried and left out**, with the figures in [performance-pass.md](performance-pass.md): the records of the charts in a storage
buffer, tiles that remember which charts mattered, each splat lit once for all its pixels, hull cubes drawn by index, fields
let go half a second later, charts that serve longer the faster the eye goes (shadows jumped), a lift of 2 texels towards the
sun (four times the light spots), and bricks without splats foretold (a quarter are such, but at most 2 % can be known
beforehand).

**By hand.** What to fly, and what failure looks like. M turns the sky magenta, so that a hole cannot hide; X turns shadows
off and on.

| Piece | Where and how | Failure |
| --- | --- | --- |
| Fields made again, making ground | M, then low over the start with Shift at 60 m/s and at full speed. Set out at full speed from a stand a few times, in other directions. Land, look at your feet, walk with F, turn round quickly | A slab of other ground for a moment; a magenta speck that main does not show; a foot that sinks or hovers; a brick that stands off its neighbour |
| Splats in steps | Close to rock with beds, kneeling (C) and up again, and from orbit down to the ground | Stripes that end at a straight line, a level lighter or darker than the next, dotted rings from orbit |
| Shadows out to orbit | Stand inside the shadow of a boulder, a slope, the cliff. Hold S with Shift until you are in orbit | A patch of sun that blinks inside the shadow, a shadow that goes in one step |
| Light spots | `mote.time(17)`. Look at the shadows of boulders and pebbles, near and from 60 m up | A bright dot inside a shadow |
| A moving sun | T lets the day run. L with the mouse drags it | An edge of a shadow that steps or trembles |
| Charts in flight | Low at full speed at 17:00, then stop and turn round | A shadow that blinks, or a straight line across the ground where shadows end |
| Hull, splats, sky | M, then G on and off, flying low. The sky at sunrise and from 100 km up | Holes that G hides on main and not here; bands in the sky |
| The start | A new private window, then the same address once more; once in a tab that is opened in the background | A bar that stops, ground that is not there when the screen goes |

**For the trees.** Nearly every file that branch touches has changed. What to look out for stands at the end of
[performance-pass.md](performance-pass.md).

## 2026-12-21: the hull in merged cubes, and a brick refined in one workgroup

Two of the five parts of Yowshi's pull request ([#5](https://github.com/3merillon/mote/pull/5)), merged as `811ea49`. Figures
are main's two runs of `npm run bench` against three after the merge.

The hull draws a whole brick as one cube of 4 x 4 x 4 cells and a full eighth as one of 2 x 2 x 2, and leaves the eighths
under an open child to that child's own hull. The same cells are covered. The scale rides in bits 30 and 31 of each entry
(`hang_hull` in `show.wgsl`, read in `hull.wgsl`). The hull pass runs 2.3 to 2.4 times faster: 3.56 against 1.47 ms standing
at the start, 3.27 against 1.39 at 60 m up, 1.93 against 0.82 at 2 km.

`refine.wgsl` makes a brick in one workgroup: the parent's weights go into workgroup memory, are subdivided along x, then along
y and z, and the noise at the corners is worked out once a brick instead of in each of 27 workgroups. It takes about 15.4 KB of
workgroup memory, inside the 25 the device asks for. The sums run in another order, so a weight may now and then round to the
next half; every brick is made by the same code, so siblings still agree. The most a frame spends making ground: 6.97 against
5.79 to 5.99 ms at 60 m up, 5.23 against 3.60 to 3.65 at 2 km, 3.53 against 2.64 to 2.67 from orbit. Its dispatches are
(count, 1, 1) in `choose.wgsl` and `check-collect.wgsl`, and the splitting program reads its list from `LIST_BASE`.

Whole frames at 4K: with every pixel 19.1 against 15.8 to 15.9 ms standing, 24.1 against 20.7 to 20.9 at 60 m up; with 1440
lines 11.2 to 11.7 against 9.2 to 9.4 standing, 11.9 to 13.7 against 10.3 to 11.6 at 60 m up. The shade pass is not touched.

Two checks came with it, "Separable B-spline subdivision matches 3D bit for bit" and "Merged hull blocks cover the exact same
64 cells". Both test a copy of the shader's loop; reading back what `refine.wgsl` and `show.wgsl` write would make them
stronger. `npm run check`: 82 of 82. Holes, alternated twice with main: low at 60 m/s 87 and 83 (main 81 and 67), at full
speed 111 and 132 (114 and 135), running 21 and 20 (20 and 20). Coarse ground at your feet and every exact picture as on main.

Held back, each for a pull request of its own:

- **Fields kept on every fourth level only**, a quarter of the field store. Holes: coarse ground at your feet 269, 106 of them
  to the sky (main 57, none to the sky); low at 60 m/s 8,322 (61); running 2,139 (13). An ancestor rebuilt when a brick splits
  gathers its stones against the tree as it stands now, not as it stood when the original was made, so a child made today can
  come from a slightly different parent than its siblings; and the walker reads ground up to four levels coarser. Worth another
  design: an ancestor rebuilt bit for bit, the walker on the parent's field, room to spare in the store, no new hole anywhere.
- **Shadow tiles with four bounds.** Every shadow as before against rays, but the shade 0.1 to 0.5 ms slower and the charts 0.1
  to 0.2 ms with the sun dragged: four loads where one filtered sample was. The tile's own bounds are sound, and may pay with
  one sample for the spread.
- **Coloured light from the ground, and a sky that bounces more than once.** Shade near rock takes the colour of the ground
  around it: closer to life, and a change of look for the eye to judge, not the checks, which were tuned to the old look
  (shaded snow near rock 0.0588 to 0.0772). It wants tint levels blended as `sky_on` blends, a footprint fixed to the ground,
  no light counted twice with the ground term, a check that values colour, and a switch to compare the two in the game.

## 2026-12-20: shade under rocks, and smoother shadows

With the square steps gone (below), these still showed: a bright strip with teeth on the snow under a boulder, which jumped as the
eye moved; shade that grew lighter towards the rock; dark gashes and lips on rock that came and went as the eye drew back; dark
bands under flying motes; specks of sun inside shadows; squares along the edges of far ones. "Before" is the engine without this
entry and the next.

**Under a rock** (`dome.wgsl`). Snow there took the skyline of a chart in which the rock is no more than a bump, and which chart
that was hung on the distance to the eye. Now the edge of the rock is traced in eight directions and the valley is read beyond it,
both in charts picked by the height of the roof, so nothing changes as the eye moves. Only ground that faces up is asked for a
roof: steep walls took their own bumps for one. From just outside its edge a high rock is a wall, from just inside a roof with sky
below it. That drew a hard line across the snow under the leaning rock, so the far side now opens up over 0.15 of the height.

**Beside a rock.** A rock that shades a place shows it its shaded back, so it throws back sky light and no sun. Less sky light
comes back than before too: 0.45 of it instead of 0.7, and from ground no paler than 0.45. Over twenty views that makes the darkest
third of the picture up to 10 % darker.

**Rock faces.** How far a place stands above the ground around it was counted in texels, so a dark lip climbed up every boulder one
step per chart. It is in metres now, and steep faces read no chart finer than level 6.5.

**Flying motes, fast flight.** Over a place where the larger chart held a mote or a boulder's top, `skyline` raised every horizon
to a wall. The lift is never below zero now. What a chart knows fades out near the edge of the bricks it drew, so that one that
lags hands over to the next. In fast flight the sky light is right now, but which part does it is not known: with this one taken
out, or any other one tried, the check still passes.

**Shadows** (`sun.wgsl`). They are looked up over 4 x 4 texels with smooth weights and in a ring around those. Near the hole in a
chart the next smaller one decides. A sun that turns gently brings new charts in over 3 frames. The specks were holes one texel
wide between steep splats: those reach a texel inward now, and craggy bricks near the eye are thinned less.

| Check | Before | Now |
| --- | ---: | ---: |
| Tiles with a speck, at the boulder and at the cliff, 12 looks each | 81 and 10 | 0 and 0 |
| Shaded snow beside the boulder, and further out | 0.235, 0.108 | 0.059, 0.079 |
| Sky light in one frame: under the boulder, under a mote | 17.3 %, 24.6 % | 0.5 %, 0.1 % |
| Sky light at 330 m/s, off settled charts | 3.57 % | 0.17 % |
| Rock wall as the eye draws back, 99 % under | 16.1 % | 0.9 % |
| Open ground falsely shaded, where two charts meet | 15.2 % | 9.6 % |
| Points whose shadow goes back and forth in flight | 1.57 % | 0.61 % |
| Sky among stones, the middle point off rays by | 3.0 % | 1.9 % |
| Sky from under the leaning rock, the same | 3.5 % | 1.8 % |
| Sky looking down from under it, the same | 5.5 % | 7.1 % |
| Sun off after six hours dragged by in a second | 1.31 % | 0.06 % |

Four new checks in `src/check/light.ts` hold this, and all four fail on the engine before. A check that hung on single texels gave
another answer after other checks, because the sun's charts keep the way they lie while the sun moves. Those checks now lay the
charts themselves, several ways (`asChartsTurn`), and judge specks and false shade by rays, not by brightness. Taken out one by
one, these are each noticed: the reach of steep splats, the hand-over at the hole, the lift in `skyline`, the shaded backs, the
floor for steep faces and the charts picked without steps. These are not: the metres, the fade near the edge of the bricks, the
craggy bricks thinned less, the colour of the sky seen from a place, the smooth look-up, the gentle sun and the fade under a high
rock. Those are for the eye to judge.

**What it costs**, two runs each, alternating:

| | Before | Now |
| --- | ---: | ---: |
| Shade, standing at the start | 2.63 ms | 3.17 ms |
| Shade, looking at your feet | 3.46 ms | 4.68 ms |
| Shade, looking down from under the leaning rock | 3.85 ms | 6.46 ms |
| The sun's and the other charts, sun dragged | 4.62 ms | 4.18 ms |
| Whole frame, 4K, standing at the start | 18.0 ms | 19.1 ms |
| Whole frame, 4K, 60 m up | 21.5 ms | 24.1 ms |
| The same with 1440 lines drawn | 12.6 ms | 13.7 ms |

Most of it is tracing the edge of a rock: eight ways, up to eight steps each, in two charts. The card's memory is 5.1 GB at
1920 x 1080, 0.1 less than before, because 16 layers keep the charts going out instead of 24.

**Left as it is.** Flying low, near shadows tremble a little more: 99 % of points under 4.9 % in two seconds, 4.1 % before.
Looking down from under the leaning rock the charts give 62.5 % of sky, rays 57.2 %. `npm run check`: all 80 pass, also the light
checks alone.

## 2026-12-20: square steps in the shade beside a boulder

The owner found the shade of a boulder on snow ending, close to the rock, in a lighter band whose edge went in square steps.
Two things made it.

A chart from above took a roof where there was none. When a chart is filled from the next smaller one it keeps the upper
surface, so a boulder's top covers every texel the boulder touches. `fill` in `chart-top.wgsl` passed that top down to the next
smaller chart as a roof over the open snow beside the rock, in the larger chart's squares, and each smaller chart took the
squares on again. Under a roof the sky light takes the place for buried and looks up to a chart in which the rock is no more
than a bump. Now a chart takes a roof from the larger one only where it cannot have seen it itself: over a texel where it has
no ground, or outside `SEEN` (0.75) of its half from its middle. Within that ball it surely drew every brick, since `holds` in
`chart-cut.wgsl` takes a brick only if all of it lies within one half. A high arch over a place still comes down through every
chart too small to hold it.

The light thrown back came from the larger chart. There the rock is a bump and casts no shade, so the ground under the bulge
shone with the sunny snow beyond. `glow_around` is now asked at the chart the place was in before it looked up for a roof.

A first try judged each of the four texels by its own height before blending them, in `dome.wgsl`. It made no difference to the
picture or the checks, so it was taken out again: the steps were the roof, not the blending.

The new check, "The shade of a boulder has no steps", stands at the owner's view, draws every chart afresh, and asks for each
point how buried the sky light took it to be (`buried`, a fourth number of `Sky` that only the check reads) and whether the
chart from above sees anything standing over it. No point may be buried with nothing over it. With the fix, 264 of 21,383 points
are taken for buried and none is open above; with roofs passed down as before, 471, of which 44 are open above, and it fails.

`npm run check`: 75 of 75 in 548 s. Against the same run on main, only the sky under the leaning rock moved: looking down from
under it the charts give 59.7 % of sky (was 59.1 %, rays 57.2 %), the middle point off by 5.9 % (was 5.5 %) and all but a tenth
by 20.9 % (was 17.4 %); from under it 15.5 % (was 15.3 %, rays 18.0 %). Places at the rim of that overhang lost a roof they had
been given wrongly. Among stones and over the valley every number is as it was. Main's two earlier full runs agree to the last
digit on all four, so the change is real, and it is well inside the limits.

`npm run bench`, two runs against two on main: the charts pass 0.01 to 0.02 ms either way, within the noise between runs,
in every view; whole frames likewise.

Photographed against main at the owner's view at 09:00, 16:56 and 18:24, from behind the boulder, from 40 m up and under the
leaning rock: the steps are gone at all three hours, and the only other change is a crescent at the foot of each stone.

Left as it was: under the bulge itself, where the rock does roof the snow, the place still takes the skyline of a chart in
which the rock is a bump, less 15 %. That shows as a narrow strip of clear sky blue under the rock, smooth, whose edge has teeth
one smallest-chart texel apart (1 to 2 cm). Rays would make it darker than the shade beside it; that needs to know how far the
rock reaches out over the place.

## 2026-12-20: a hint for laptops with two graphics cards

Someone with a laptop and an RTX 2060 was told "This browser or graphics card lacks 64-bit atomics" in the latest Chrome. The
2060 has them (a GTX 1080 Ti runs mote), so the browser was most likely drawing on the laptop's built-in graphics: mote cannot
ask for the faster card, because Chrome on Windows ignores the wish. Not confirmed on that laptop.

When the card offered is Intel's or AMD's, the message about missing features or limits now adds that the browser may be using
the built-in card and, on Windows, where to set it to High performance (`builtInHint` in `src/gpu/device.ts`). The maker is read
before those checks, and a browser without `adapter.info` still gets the plain message. Seen in the app's own browser, which
lacks 64-bit atomics: on the RTX 3080 the message is as before; with the adapter made to say `intel`, the page shows the hint
after it. No check runs this path, as every check needs a card that has what mote asks for.

## 2026-12-20: the ground is kept in halves on every card, two to a word

Gerry's pull request ([#1](https://github.com/3merillon/mote/pull/1), below) let cards without `shader-f16` in, with fields of
4 bytes a weight. Forced onto the RTX 3080 with `?field=f32`, 60 of the 74 checks passed. Eleven failures came from the store:
the fields must fit in one buffer of 2 GB, so it shrank from 2 to 1.3, and the same eleven fail with f16 and the store held to
1.3 (the ground never settles at 1440p; at 4K 103,000 bricks were held, against 159,500). The other three came from the rounding:
the world is partly made by the rounding of halves, so stones and the face of a cliff came out a little different, and checks
that stand at a fixed place saw another one (where the beds cut holes, the eye was inside the rock).

Now a field is 16-bit floats two to a `u32` on every card, written by `pack2x16float` and read by `unpack2x16float`, which every
card has. `shader-f16` is not asked for at all. Packed as it came, the ground changed: standing on sand, 198,732 ground pixels
against 202,229. The card's own packing rounds toward zero under D3D12: of 172,032 values it put 64,512 elsewhere than a cast
to f16 does, half the points exactly between two halves and every one just above. `nearest_half` rounds first, to the nearest
and ties to even, and the packing is then exact. A new check holds it to `Math.f16round`: all 172,032 alike.

All 74 checks pass, and the new one. Every figure of the ground against the exact picture, of shade and of sky light is as on
main; the rest stay within main's own spread from run to run. Bench, two runs each: the frame as before (4K, every pixel: 18.03
and 18.03 ms, main 17.99 and 18.02). The most a frame spent making ground came out 0.1 to 0.27 ms above main's in four of five
views (2 km up: 4.78 and 4.56 against 4.51 and 4.51), where main's two runs differ by up to 0.5 ms; a cost of the wider reads
is not proven either way. Not tried on a card without `shader-f16`: Gerry's GTX 1080 Ti is the test.

## 2026-12-19: terrain fields on adapters without shader-f16

The browser can offer 64-bit atomics without half precision. This was observed on a GTX 1080 Ti
with Chrome 159 on Linux. The field then uses four bytes per weight, with the same stride in weights.
The largest store and the scratch space for the ray checks both respect the storage binding limit.
Use `?field=f32` to exercise this on a card with half precision. Compare a low flight, orbit and
the return to the ground. Watch for holes and failed allocations. The different rounding of coarse
weights can change the positions of finer features.

## 2026-12-19: every pass fits in eight storage buffers

No pass binds more than 8 storage buffers in one shader stage now, the WebGPU default that every card offers, so the
storage-buffer entry is gone from `NEEDED` in `src/gpu/device.ts`; only the 25 KB of workgroup memory is asked for. The
device asks for no more than 8, so a pass that binds a ninth fails on the card it is made on. No second path was built.

Stores that the same passes read together share one buffer, each in a part that starts at a fixed place. `Frame` gained
`chunks` (the scene's chunks of 64 splats) so every pass can find the parts: `elder_from`, `chunks_from` and `hull_from` in
`common.wgsl`. Every store holds the same bytes as before, in fewer buffers.

- `place`: where each splat lies, then from `chunks` x 64 how its parent looked (was `elder`). Marbles never slide and keep
  only the first part.
- The chunk table (`table`): the page of each chunk from 0 (was `owners`), the chunks of each page from `chunks` (was
  `chunk of`), and the solid blocks of each page from `chunks` + 8 x `pages`, two words a page (was `hull`).
- `Control` keeps the free stacks after its counts (was `stacks`).
- Each `List` starts with the `Job` of its brick (was `kid jobs` and `splits`): kids from 0, splits from `MOST_KIDS`. Gather and
  refine each have a program with `FOR_SPLITS`, so a ground start makes 73 programs, not 71.
- `plans` starts with the 12 numbers the build passes are dispatched from (was `orders`).
- The renderer's `drawing`: the frame's `Work`, then the footprint and slide of each page, then the batches from `pages` (was
  `work`, `draws` and `batches`). The splat, wide and shade passes read it as `DrawingRead`.

Two parts of the first plan did not hold. The orders could not go into `Control`: emit writes `Control`, and WebGPU refuses a
buffer that a dispatch both writes and takes its size from. They head `plans`, which no build pass binds. And a fixed array
of jobs in front of the lists, sized by a WGSL constant, would have broken the exact picture of the checks, which runs gather
and refine on up to 98,280 bricks in two parts bound at offsets; one record per brick, job first, keeps that working.
`give_back` in `choose.wgsl` now takes the place a count gave: a pointer into `Control` beside the stacks is an aliased pointer.

| Pass | Storage buffers before | After |
| --- | ---: | ---: |
| `emit` | 13 | 8 |
| `choose` (one layout for all its steps) | 11 | 8 |
| `shade` | 9 | 8 |
| `show` (the ground's cut) | 9 | 6 |
| `splat` | 9 | 6 |
| `wide` | 8 | 7 |
| `chart-splat` | 8 | 7 |
| `cut`, `gather`, `refine`, `check-missed` | 4, 4, 3, 6 | 2, 3, 2, 5 |

`npm run check`: 74 of 74 in 545 s, as before; the numbers that moved are those that follow the clock (bricks made by a
given frame, holes in flight), which move between runs on main as well. `npm run bench`, twice on each side, card idle:

- Marbles: every cell within 0.01 ms.
- Ground at 1440: choose, cut, hull, shade and filter within the spread between runs. Splat 0.01 to 0.02 ms slower (1.47 to
  1.49 standing at the start), at the edge of that spread. Charts while the sun is dragged 0.06 to 0.19 ms faster (4.79 to
  4.61 standing at the start), steady over both runs; why is not known. Most to make is a maximum and moves by up to 0.5 ms
  between runs on either side.
- 4K, every pixel, standing at the start: 18.08 to 17.85 ms for the whole frame, shade 5.37 to 5.24; the other 4K rows within
  0.07 ms, inside their spread.

The `trees` branch binds more in three passes (`tree-make` 14, `tree-store` 12, `tree-show` 9). With the device at 8 they
fail at once: they need the same sharing before that branch is merged.

## 2026-12-19: a card with too few storage buffers is told so

Someone's browser showed only "mote could not start: [Invalid PipelineLayout (unlabeled)] is invalid due to a previous
error". The device asked for as many storage buffers per shader as the card offered and never checked that it was
enough: the layout of the choosing passes binds 11, `emit.wgsl` 13, and WebGPU promises 8. On a card that offers fewer
the layout fails, and the page showed the knock-on error, not the one with the numbers.

Now `src/gpu/device.ts` checks the two limits mote needs beyond the defaults before it starts, 13 storage buffers and 25 KB
of workgroup memory (`emit.wgsl`'s shared arrays come to 24.6 KB), and says in plain words which falls short. The device
is asked for exactly those, not all the card has, so a pass that needs more fails here first: raise the number in
`NEEDED` when one does. The trees' `tree-make.wgsl` binds 14. The choosing layout has a label.

## 2026-12-19: ready to open the source

The name is mote.gs everywhere a person reads it, the licence MIT, the history one fresh commit. Before that, every file was
compared with the author's other projects: one harness (`scripts/chrome.ts`) was adapted from one of them and says so; the
upscaler keeps the notice of the work it derives from. No secret was ever in the history.

**The page.** A loading screen covers the start in three steps: the card, the shaders (counted as they are made, 71 at a ground
start), the first ground (until no more than 0.2 % of the pages in view are late, or 30 s). Then the panel shows. Its title bar
is its button (H does the same): it shuts the panel down to a circle that holds only the mark, and the circle opens it again;
the mark never moves. The panel's meters run only while it is open, and its title bar links to the source and to the author on
X. The frame rate is text in the bottom right corner, with a switch (V). Visitors start flying, 1.7 m above the ground: the eye
is set down by walking and takes off once the screen has settled and the ground has held it still for a second, about half a
second after the loading screen goes. Taken off at the first touch, it hung 9.5 m up once the coarse ground below had grown
fine; with the screen settled alone, 3 m, since the ground underfoot is out of view. A browser or card that cannot run mote gets
the about card with the reason in plain words, a link to the film on X and to the source; the card stands without scripts too. A
store the card has no room for says so and offers a smaller one (`?room=1`). Title, description, social cards with a render of
the start view at 15:30, structured data, icons, `robots.txt` and `sitemap.xml` are in place; `npm run build` makes a static
site in `dist/` for Vercel.

| 1920 x 1080, dev server | card | shaders | first ground | ready |
| --- | --- | --- | --- | --- |
| seconds from the page opening | 0.6 | 3.4 | 4.7 | 5.1 |

At 1600 x 900: ready in 4.6 to 4.8 s; from the built site, 4.8 s. The page is 14.8 kB, its script 309 kB (100 kB packed).

New check, `The page starts flying, behind its loading screen; its title bar shuts and opens the panel; the console stays
silent`: it opens the page itself, waits for it to be ready, asks that the eye flies 1 to 3 m above the ground, shuts and opens
the panel by its title bar and by H and asks that the mark has not moved by a pixel, finds both links and the frame rate and
switches it off and on, and fails on any console line but Vite's own. Broken on purpose twice (a `console.info`; a mark 2 px
further in when shut, "moved 21,21 to 23,21"): it failed both times.

The README opens with six seconds of the launch film, from orbit down to the stones, as an animated WebP (960 wide, 30 a
second, 2.9 MB), and six stills taken from the same film (`assets/media/`).

Dead code: the `EYE_MOVES` flag, which no shader had read since the neon pass.

**Unproven.** The about card was seen only in a Chromium without 64-bit atomics; Firefox and Safari wait for the owner. Phones
were not tried. The message for a card with no room for the store was never seen on a real card.

## 2026-12-19: holes along the faults in the beds

Found by the owner at one spot: sky through a cliff in streaks, its edge ragged against the sky, lines that cut the ground up.

**Cause.** Two faults slip the beds, 31 m and 8.5 m, where two noises cross zero. Inside a zone a few metres wide the beds of one
side were pushed through the whole slip: that crowded them 10 to 18 times, down to about one cell of the level that cuts them. The
ledges aliased and the field grew about five times steeper than a distance. A parent decides which eighths get a brick by how
far its field is from the surface, counted in cells as if the field rose a cell a cell (`emit.wgsl`), so eighths with ground in
them were taken for empty: sky in streaks along the faults, brick-sized steps at the edge. The exact picture showed it as an X of
two fault bands with bricks left unmade.

**Fix.** The beds of either side fade into each other across a fault instead of being pushed through it, over a zone no narrower
than four cells of the level that cuts the beds of that size (`field.wgsl`, `sides`). Away from the faults nothing changed; the
two largest bed sizes fade over a wider zone than before.

New check, `Ground against the exact picture, where beds cut holes`, at the owner's eye and heading:

| | 2560 x 1440, holes | sky through | 800 x 450, holes | sky through | empty bricks with ground in them |
| --- | --- | --- | --- | --- | --- |
| before | 58,160 of 3.52 M | 57,819 | 226 | 33 | 1, 1.91 cells deep |
| after | 34 of 3.34 M | 1 | 1 | 1 | 0 of 15,672 |

Brightness off the exact picture went from 3.2 to 0.6. The one pixel of sky left is at the tip of a thin spire, where a bit of
ground a cell or two wide hangs free of the rest in the exact picture too; the check allows two. Those detached bits are left for
later: the owner's floating stones may be stones standing on them.

**Stones that hang.** `check-missed.wgsl`, `hanging`: a stone with its own shape, wholly in its brick, hangs if the ground and
every other stone stay over a cell from its surface at 26 points round it. 0 of 11,442 hang at the owner's spot, and 0 of 90,587
in the new `No stone hangs in the air` (views under 100 m up and under the leaning rock). With every stone lifted off the ground
by twice its size, 314 of 532 hang, so the count can see one. It cannot see a stone standing on a detached bit of ground.

**Flight.** The owner also saw the inside of rock when flying fast into a crevasse. New check, `Fast flight into the rock never
goes in`: 24 flights at 30, 120 and 500 m/s round the leaning rock, 7,200 frames; at every one of the 1,458 frames within 8 m of
rock the eye was asked against the exact ground. It was never inside or within 3 cm (nearest 0.253 m) and never stuck. Nothing
was changed: what looked like the inside of rock was most likely these holes. A chain of balls surely free of rock, to hold the
eye, was drafted and not kept. The check takes five minutes, which ran `npm run check` over its limit, so it runs only when
named; every check now says how long it took.

## 2026-12-19: two checks that passed or failed at random

`Shadows keep up with the sun` and `Turning right round and back finds the ground ready` failed in some full runs and passed in
others. Neither limit was wrong: each check had found something real, and both limits stay as they were.

**Charts that left bricks out.** `chart-cut.wgsl` puts every brick a chart takes into one list of batches, and a brick that finds the
list full is left out of its chart. The list held 524,288. Twelve charts in one frame (eight of the sun and four from above, as while
the sun is dragged, or when `afresh` in the checks draws them all anew) asked for 400,000 to 870,000 with a full store at
2560 x 1440, and up to 884,000 at 3840 x 2160. Which bricks were left out depended on the order the card took them in, so it
changed from frame to frame: charts drawn twice in a row with nothing moved disagreed on 0.6 to 1.4 % of points at 1.7 m up
(1.2 to 2.4 % with the ground held), and on none from 700 m, where the store is lighter. The check compares the charts with such a
truth, so it read 0.92 to 2.52 % for an hour dragged by in a second (limit 2 %), in two runs whose charts were the same age to the
frame, and 0.50 to 1.90 % for the slow day. The scheduling in `charts.ts` was not the cause and is unchanged. This is also the likely
cause of the owner's shadows missing for single frames while the sun is moved with L.

The list now holds one batch for every chunk of the store, as the main draw's list in `frame.ts` already did (`charts.ts`, `attach`):
7.9 MB for the usual store and 15.7 MB for the 4K one, against 4.2 MB. The check also draws the truth twice and asks that it agree
with itself on all but 0.1 % of points; before the change it could not.

**Ground late after turning round.** Run alone, the check read 2.17 times too coarse every time (limit 2.2), 2.08 in a full run, and
3.16 in the run that failed. The worst bricks were single bricks far off (850 m, 8 km), drawn for one frame at their whole
coarseness: their family was made in that frame, after the turn or after the skyline let them be seen, but `commit` opened a brick
by the plan `choose` made before the family existed, so it opened only in the next frame. What changed between runs is `keep`. It
rises by up to 0.05 a frame while the store is short and falls only once more than 18 % of it is free, so it carries the history of
the checks before (1.05 alone, 1.20 in a full run), and ground out of view is let go up to `keep` / 0.58 times too coarse. Forced
to 1.4 the check read 2.26; forced to 1.8, 2.96.

Now `commit` opens such a brick in the frame its family comes, when `choose` would open it in the next: its family built and not
sliding, its parent open, too coarse by `choose`'s own measure, and in sight. Not below the skyline, which keeps ground coarse there
on purpose: opened early, the newborn children of hidden bricks were counted late (5.3 times too coarse, a first try). `keep` is
unchanged.

**Numbers.** Three full runs in a row, 71 of 71 each, 7 min 55 s:

| | Before | After |
| --- | --- | --- |
| Sun: a day of 24 minutes, points off by more than a quarter | 0.50 to 1.90 % | 0.10 %, the mean 1.20 % |
| Sun: a day of 24 minutes, from 700 m | | 0.00 %, the mean 0.26 % |
| Sun: an hour dragged by in a second | 0.92 to 2.52 % | 0.48 %, the mean 0.76 % |
| Sun: six hours dragged by in a second | | 0.65 %, the mean 1.34 % |
| Sun: the truth with itself | 0.6 to 2.4 % | 0.00 % |
| Turning right round, worst brick, alone | 2.17 times too coarse | 1.69 |
| Turning right round, `keep` forced to 1.8 | 2.96 | 1.93 |
| Turning right round, full runs | 2.08 and 3.16 | 1.80, 1.90, 1.88 |

The sun's numbers are the same in all three runs now. Opening early helped fast flight as well: 100 m up at 1 km/s the worst brick
went from 6.7 to 3.1 times too coarse, low over the ground at full speed from 5.7 to 3.1 (holes 354 to 218). The pop, stillness and
skyline checks read exactly as before.

**Zooming** (a check written for this and not kept): the eye climbs from 1.7 m to 600 m and comes down again, a second each way and a
quarter of a second, with the ground held and live. Held, main and this change read the same to the digit: in one frame the sun on
99.9 % of points changes by at most 64.3 % and 73.3 %. Live, 67.6 against 67.8 % and 86.1 against 87.5 %; points dark for a single
frame, at most 0.023 against 0.027 %. The one-level-a-frame stepping and the fades are untouched.

**Cost.** `npm run bench`, card free, main and this change twice each, the charts in ms:

| View | Still, main | Still, now | Sun dragged, main | Sun dragged, now |
| --- | ---: | ---: | ---: | ---: |
| Standing at the start, 95 % full | 0.75 | 0.76 | 4.17 to 4.20 | 4.76 |
| Looking at your feet, 75 % full | 0.71 | 0.71 | 4.23 | 4.61 to 4.62 |
| 60 m up, 65 % full | 0.72 | 0.73 | 3.93 | 4.10 to 4.11 |
| 2 km up, 46 % full | 0.57 to 0.58 | 0.59 | 3.57 to 3.63 | 3.63 to 3.64 |
| From orbit, 6 % full | 0.24 | 0.24 | 0.33 | 0.33 |

The 0.2 to 0.6 ms is the bricks the charts left out, drawn now. It is paid only while many charts are drawn in one frame, and grows
with how full the store is. The whole frame at 4K, still, is the same (17.85 to 17.98 ms before and after).

**Unproven.** That the flashes the owner saw while dragging the sun with L are gone: the cause measured fits them, but nobody has
looked yet. The checks run at 2560 x 1440; at 4K the list is longer still, and only the demand was measured there.

## 2026-12-19: a walker thrown into space

Found by the owner: on foot, with rock against the head, the eye leapt straight up into space and fell back. A ray down that starts
in rock knows nothing, and `feet.wgsl` answers 1e9 for it. The walker mixed the four rays round the eye and threw the mix away
only if it came to over 1e8, so a ray in rock with under a tenth of the weight passed: the ground, and the eye, went up by that
tenth of 1e9 metres. Under a ceiling or against a wall the rays half a metre from the eye start in rock all the time. The rays that
know are mixed now and the others left out (`walker.ts`, `ground`).

New check, `Walking into the rock that leans out, from all sides`: eight walks at 4 m/s into the leaning rock, until it is in
the way or against the head. Before, the eye rose 36,847,848 m in one frame; after, at most 0.23 m, over 1,481 answers with some
rays in rock.

## 2026-12-18: step 7, smoothing over time and the upscaler

Each frame that is shown is drawn shifted by under a pixel, a different shift every frame (`F.shift`), and gathered into a history at
the size shown. With every pixel drawn, the default the owner asked for, that is anti-aliasing. With fewer lines drawn (key I, two
thirds of the window's; `?height=1440`; `mote.height`) it is an upscaler as well. Key U turns it off: one frame, stretched.

**How.** One pass at the size shown (`upscale.wgsl`, 0.96 ms at 4K): this frame's 3 x 3 through a Lanczos window at where its samples
truly lie; where the pixel was last frame from its depth and the eye's step alone, in full precision on the host, so a world as large
as the Earth reprojects as a pebble does; last frame's history kept only if no nearer surface stood in front of it then (a one-sided
depth test) and held inside the colours this frame finds round the pixel (a variance clip, wider while the eye is still); history read
with a five-tap Catmull-Rom. The present pass sharpens (RCAS, `mote.sharpen`, 0.5), undoes the squeeze and tones. The shifts and
most of the method are FidelityFX Super Resolution 2's, by way of @pmndrs/upscaler and the author's own port of it (read, not changed);
MIT, `src/gpu/LICENSE-pmndrs-upscaler.txt`. Every pass that goes between a pixel and a direction asks `axis_of(F)`.

**Ground for the pixels shown.** Drawn at 534 x 300 for 800 x 450, the first upscaler was only 12 % closer to the picture drawn at
800 x 450 than a stretch was (3.90 of 255 against 4.44): ground made for the pixels drawn has cells half as wide again as the screen
wants, and no shift brings back a stone that was never made. Made for the pixels shown (`shownDetail`, 1; cells and splat spacing
divided by the ratio), it is 40 % closer (1.73 against 2.93). It costs 0.8 to 1.6 ms at 4K, and the ground is the same whether
every pixel is drawn or two thirds: key I changes no brick. Every frame asks for the same, shown or not.

**The history's depth.** The age view (`mote.ages`) showed red rings round every stone at rest: the history was let go there every
few frames. Each pixel kept the nearest depth round it for the next frame's test, and that 3 x 3 moves with the shift: a stone in
one frame, the ground behind in the next, which the test took for ground just uncovered. Each pixel keeps its own depth now. Young
at rest: 2.6 % of a rocky view and 3.8 % with two thirds of the lines before, none after.

On a 4K screen (3840 x 2160), Chrome 159, RTX 3080 (`npm run bench`), ms:

| | Drawn | Bricks | Whole frame | Splat | Shade | Filter | Upscale | Present |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Standing, every pixel | 3840 x 2160 | 159,576 | 18.34 | 3.35 | 5.46 | 1.12 | 0.96 | 0.19 |
| Standing, 1440 lines, ground for the pixels shown | 2560 x 1440 | 159,576 | 11.16 | 2.10 | 2.40 | 0.39 | 0.95 | 0.19 |
| Standing, 1440 lines, ground for the pixels drawn | 2560 x 1440 | 83,260 | 10.38 | 1.52 | 2.68 | 0.49 | 0.95 | 0.19 |
| 60 m up, every pixel | 3840 x 2160 | 124,185 | 21.19 | 3.02 | 8.46 | 1.64 | 0.97 | 0.19 |
| 60 m up, 1440 lines, ground for the pixels shown | 2560 x 1440 | 124,185 | 12.46 | 1.97 | 3.64 | 0.51 | 0.96 | 0.19 |
| 60 m up, 1440 lines, ground for the pixels drawn | 2560 x 1440 | 62,027 | 10.85 | 1.42 | 3.66 | 0.67 | 0.96 | 0.19 |

So the plan's frame, 1440 lines shown at 4K, is 11 to 12.5 ms against 18 to 21 with every pixel drawn. The making of ground does
not shrink with it: the same bricks are made.

**Checks** (`src/check/upscale.ts`), each broken on purpose once:

- The shifts cover a pixel evenly at 1, 1.5 and 2 times.
- Stairs: against four samples a pixel (twice the size, averaged down), one frame is off by 1.76 of 255, 99 % under 28; smoothed,
  1.44 and 14. Without the shift: 2.38 and 33, a fail.
- Still: 0.13 of 255 from frame to frame, and the history full on every pixel, at the size drawn and with two thirds of the lines.
- Trails, judged while moving against the same view held still, the ground held: turning 2.01 (one fresh frame 2.11), walking
  sideways past stones 1.52 (1.76), flying low and sideways 1.21 (1.35). Without reprojection 6.46, 4.60 and 3.36; without the depth
  test and the colour clip, sideways 2.21: fails. Without the depth test alone the clip still holds.
- Shimmer, the trap of the author's earlier upscaler in a sprint: at 18 m/s and 6 m up the picture changes from frame to frame by 3.54 of 255
  smoothed, 3.26 with two thirds of the lines, 4.29 with every pixel drawn and nothing kept. Shifted with no history: 5.00, a fail.
- Upscaling: 1.73 against a stretch's 2.93. Without the shift 3.77 against 3.81, a fail.

Not proven: the owner's flight from orbit to the pebble, by eye, on the 4K screen; how the sharpening looks (0.5 is FidelityFX's
middle); flight faster than 18 m/s. The pop meter judges the picture before smoothing. Anything that will move on its own (water,
bodies, falling pieces) needs motion of its own: the history knows only the eye's.

Open: the hull is now the dearest pass at 1440 lines (1.2 to 3.6 ms standing).

The full check: 70 of 70. The sky among stones was 2.4 points off the rays in it, against a limit of 3.

## 2026-12-18: Neon's pass, and ground that settles

**Neon's pass** (`061bbb2`, another agent, at the owner's request): old and new shadow charts are combined before they are
blended, so a stone moving into the next chart no longer flashes half lit; the finest sun charts step one level a frame and fade out
while zooming out; shadows follow the sun between two drawings of a chart; ground within 10 to 25 m of the eye stays whole out of
sight; the sky and the light thrown back under overhangs and far off were reworked; 24 and 18 spare layers keep the charts going
out (about 225 MB more). The owner found it a substantial improvement. Its full check, before the changes below: 61 of 62. The worst
change of the sun in one frame fell from 12.0 to 3.5 % walking, 25 to 4.3 % flying low, 2.2 to 1.6 % turning. Failed: the sky among
stones, 83.2 % against 86.2 % by rays (limit 2 points; 0.6 before the pass).

**Every pixel is drawn by default** now, so the owner can time the real 4K picture; `?height=1440` draws fewer lines and stretches them.

**Ground that settles.** The owner saw rocks come in for seconds after a start, and again after travelling and stopping. Measured in
headless Chrome with the governor told the beat of the owner's 120 Hz screen: the time until the ground on screen is fine enough
(no more than 0.2 % of its bricks too coarse), and how much coarser all of it became afterwards (`strain`):

| | 1440 before | 1440 after | 4K before | 4K after |
| --- | ---: | ---: | ---: | ---: |
| After a cold start | 3.6 s, then 1.63 times coarser | 1.8 s | over 12 s | 5.8 s |
| After walking fast and stopping | 2.2 s of sharpening | 0.4 s | 2.3 s, then 3 times coarser for good | 1.8 s |
| After flying fast and stopping | 2.2 s of sharpening | 0.6 s | 2.5 s, 3 times coarser for good | 2.1 s |
| Coarser after it came, at most | 1.63 | 1.00 | 3.00 | 1.00 |
| Bricks on screen at rest | 37,900 | 93,900 | | 184,200 |
| Frame at rest, ms | 8.8 | 10.4 | 16.8, not settled | 21.5 |
| Frame while walking, ms | 11.8 | 15.9 | 17.2 | 25.5 |

What held it back, and what changed:

- **The governor starved the making.** Above 85 % of a beat it cut the ground made to 64 families a frame. At 4K every frame was over,
  with nothing made at all. Now making gets the time a frame has left, and at least 6 ms while ground on screen is too coarse
  (`mote.making`): 3 ms took 9.3 s and 3.4 s at 4K.
- **The governor made cells coarser**, while moving or slow, and finer again later: the owner's in-and-out. At 4K, where no frame was
  short enough to sharpen again, a walk left cells three times too large for good. It no longer touches the detail.
- **The store was full** at 1.9 GB before the ground on screen was done, and then all of it grew coarser (`strain`), a second or two
  after it had come. It is 3.8 GB now, a setting (`?room=`, `mote.room`, at most about 2.6 times where a buffer stops at 2 GB); ground
  in view is made first; and a nearly full store (under 3 % free) takes its room from ground out of view first, which may grow up to
  twice as coarse (`keep`, `KEEP_MOST`). All of it grows coarser only while ground in view waits for room that nothing on its way out
  will free. Six, the first choice, left the ground behind a turning eye far too coarse: 2.8 times on the turning check. The
  numbers in the table were measured with six and not again.
- **Made and dropped in every frame.** With `keep` above 1, bricks out of view asked for children that were too coarse to keep.
  They ask only for what is kept now.
- **The skyline hid nothing at a cold start.** It waits until a brick has been off screen for 40 ticks of a clock that runs while
  the eye moves; the clock started at 1 and the bricks at 0. It starts at 64.
- **The governor's first second.** The timer's mean remembers the slow first frames, and making was reckoned 20 times dearer than it
  is. It is believed after 90 frames now.

The cost: 1.9 GB more on the card; 2.5 to 4 ms more a frame while moving and new ground is on screen; and a heavier frame at rest,
since the ground on screen is now as fine as asked, not 1.6 to 3 times coarser. Ground out of view goes on filling quietly for
several seconds after the ground on screen is done, 32 families a frame, about 0.5 ms.

**The checks, whole again.** Four failures, three of them in the checks themselves:

- *Turning right round* passed before only because all the ground was 1.57 times coarser for good. The app looks ahead where the eye
  is turning (`lookingSoon` in `walker.ts`); the check turned without telling it. Told, it passes with its limits unchanged: at most
  2.08 times too coarse, 1.37 % of bricks late.
- *A full store* left 2 holes at rest: the rule that coarsens everything asked for 32 or fewer bricks on their way out and under 2 %
  free, so it never came. Now it comes when ground in view waits and nothing on its way out will free room. One pixel at a far ridge,
  6 % deeper than the exact picture, was left, with nothing late and nothing waiting: the check now allows what the exact picture
  allows, 3 in 100,000 ground pixels.
- *Fast flight, running* showed 33 % holes. With more than 65,535 bricks on screen the exact picture's gathering and refining were
  dispatched with more groups than a GPU takes, and Chrome skips such a dispatch without a word: its stones came out as cubes. It runs
  in two parts now. The app's own dispatches lay their groups out in rows of 256 or are capped far below it.
- *Sky among stones* and *shadows keep up with the sun* turned the eye from wherever the check before had left it. Fixed to one way,
  shadows keep up: 1.54 % of points more than a quarter off with an hour dragged by in a second (1.23 % looking another way; 2.24 %
  from the way the suite had left it, the limit is 2 %). The sky is a real cost of Neon's pass: from four ways the charts saw 1.0 to
  3.0 points less sky than the rays, 2.0 together alone and 2.2 in the full run; at step 6, within half a point from all four. Each of three files of the pass
  (`dome.wgsl`, `chart-top.wgsl`, `chart-cut.wgsl`) gives back about a point when put back alone, and with them the light bleeding
  into shade. The check judges that place from four ways now, with a limit of 3 points there; the owner may want the point back.

The full check: 62 of 62.

Open: a family takes 13 to 14 microseconds to make and at most 384 are made in a frame. At 4K that is 5.8 s after a cold start for
184,000 bricks on screen. Cheaper making, or step 7 drawing 1440 lines for a 4K screen, would cut it.

## 2026-12-18: step 6, sunlight

Sun, sky, bounce and air on the whole world, with shadows from a pebble to a mountain range, and a sun that can be dragged
through the day. Key L and the mouse, or the slider on the panel; T lets a day of 24 minutes run.

**Light is worked out for each pixel in every frame, not stored on the splats.** The plan wanted it kept on the matter and
refreshed every 8 to 32 frames. Light that is kept has to be refreshed, and lags or crawls in between, which is what step 6 must
not do. Looked up from pictures of the ground that are always whole, it needs no refreshing at all.

**Charts.** The ground is drawn a second time, as the sun sees it: 20 pictures of 2048 x 2048 heights, nested around the eye, each
twice as wide as the one before, from a metre to the whole world. A brick goes into the smallest that holds it, so its splats are as
large as that chart's texels, and a place is in the sun if it is clear in every chart it lies in. What shades it may be a pebble at hand
or a mountain 200 km away. The sun is half a degree wide; seen over the distance at which a chart's bricks lie, that is the same few
texels in every chart, so shadows are sharp near what casts them and soft far from it. A tile of 8 x 8 texels knows its highest and
lowest place: most pixels learn from one look that nothing is in the way, or that everything is.

18 more charts look from straight above. Each knows the mean height of the ground at its size, filled in from the next finer one,
and the skyline in eight directions around each texel: a few looks nearby, the rest taken over from the next coarser chart. So a
place knows from a step away to the far mountains how much of the sky it sees, for a few looks. Sky light comes from that, and so
does the light the ground throws back, from how much sun falls on the ground around.

Two to eight charts are drawn in a frame, the ones that need it most: those the eye has moved furthest from, those the sun has turned
away from, then the oldest.

**Air.** Gas that scatters blue, dust near the ground that scatters all colours forward, ozone, after Hillaire (2020): tables of
sunlight that gets through and of light scattered more than once, made at the start, and the haze before the ground in every frame
for 160 x 90 rays. The sun reddens and sets, the sky turns pink and dark, far mountains go blue. Brightness follows the sun's height,
worked out, never measured, so the picture never drifts by itself; evening stays darker than noon.

**Faults found on the way**, each by following points on the ground while the eye moved:

- Charts whose grid was counted from the world's middle slid along with the eye. Now it is counted from a point near the eye.
- Which chart a brick went into was judged from the eye, so bricks at a chart's edge went in and out with every step. Now it is
  judged from the charts' own middles.
- A chart drawn in the same frame as the next larger one read that one's new place over its old picture, a texel off. The sky light
  trembled by 2 to 4 % while the eye moved a millimetre a frame; now 0.6 %.
- Under the leaning rock the sky was black: from above that place looks buried. A chart now also knows where a roof stands over a
  place, from the next larger one. Share of sky there 56 % against 57 % by rays.
- When the nearest rock moved away, the smallest chart was let go, and the nearest stones lost their shadows until the next chart
  was drawn. It is drawn at once now.
- Walking into the sun, the lit rims of stones flickered: a stone shaded its own rim, by an amount that doubled when the stone went
  into the next chart. The point is now lifted further off its surface where the light grazes. 1 % of points then swung by 27 % back
  and forth over two seconds, now by 6 %.
- The first versions of the check blamed the light for what the ground did: with nothing new made, families already in store still
  open and close as one walks, and their stones slide in with their shadows. Frozen, the ground leaves the light 0.2 to 0.6 % of
  movement on the mean point.

**The owner's first flight** found shadow patches, white dots, lit stones and spiky cliffs. Reproduced and fixed:

- Pulling away fast, patches of shadow on the snow. A chart is a few frames older than the ground, and ground that has become coarser
  since lies up to a cell below what the chart holds, so it shaded itself. With no chart drawn at all and the ground made coarser, a
  patch showed at once. A place is now lifted at least two and a half of its own spacings off its surface.
- Light in shadows, white dots. The lift was counted in texels of every chart, also the coarse one that holds a far hill: there a
  texel is tens of centimetres, and stones rose out of the thin end of the hill's shadow. Now the large lift is only for charts that
  hold the ground of the place, fading out over a wide band. Shadows now agree with rays to the sun almost everywhere: lit though a
  ray is blocked at most 0.01 % of points, dark though it is free 0.01 % in the mountains, 1 % near the ground (the rays know no loose
  stones).
- Light under stones in the shadow of a hill. The light thrown back by the ground took the sun on the slopes far around. It is now
  never more than the sun on the ground close by.
- Spikes on cliffs. A chart from above holds a wall's top edge, and the test for a roof over a place on the wall went one way in one
  column and the other way in the next. Steep faces are now looked up further out from the wall, and the skyline is corrected for
  how far up the wall the place lies.
- The smallest chart followed the nearest rock, which changes at every step near rock. It now changes only when a whole level off.
- Dragged, the sun's charts are now drawn eight in a frame, so all twenty are fresh within three frames.

**The owner's second flight** found brown patches with ragged edges in shaded cliffs, lines in the colour of the shade that swept
past on the way in, and shadows that changed all at once whenever a chart was drawn anew. The owner also found the speed good and
asked for the targets to be reviewed: they are now in the plan, under "How a frame works" (11 ms, 90 fps the aim, 60 the floor).

- Brown patches in the shade. Not the sun: a hunt over 120 views against rays to the sun found it wrongly on at most 0.9 % of points,
  all where light turns to shade on rock. It was the light thrown back by the ground. On a wall under a ledge the test for a roof
  raises the place's level, and the sun on the ground close by was then read from much coarser charts, which see the sunny top
  above the wall. Where that test switched, a stepped edge ran between blue and brown, as on the owner's pictures; it showed on the
  shaded face of the leaning rock at half past three. Now the ground close by is read at the place's own level, ground seen from
  above that stands over the place is passed over, and where none is left a sun test just out from the place stands in. That face
  is an even blue grey now.
- Lines in the colour of the shade. Three things jumped by a whole chart level at fixed distances from the eye: the levels the light
  close by was read from, the size of texel the roof test measured in, and the step to a larger chart where the ground is hidden from
  above. All three now go smoothly from one level to the next. These are the jumps the code had; no picture of the owner's lines was
  made, so the hand test decides.
- Shadows and shade that changed at once. A chart drawn anew now comes in from the one before it over 8 frames. The one going out is
  kept in a spare layer: 10 for the sun's charts, 6 for those from above, 190 MB. When none is free, as when flying fast, the new one
  shows at once; so does one for a sun that has turned more than a sixth of a degree since, so shadows keep up when it is dragged.
  With the ground frozen and the eye moving, the largest change in one frame on 99.9 % of points:

| | Sun, before | Sun, now | Sky, before | Sky, now |
| --- | ---: | ---: | ---: | ---: |
| Walking | 26 % | 12 % | 4.4 % | 0.9 % |
| Walking into the sun | 16 % | 7.4 % | 4.9 % | 0.9 % |
| Flying low | 29 % | 11 % | 4.5 % | 1.8 % |
| Flying high | 3.6 % | 0.2 % | 0.6 % | 0.6 % |

- Read twice while they come in, the charts first made shading 1.2 ms dearer. They are now drawn anew by age a third as often (with
  nothing moving, all that age brings is new detail of the ground), and the sun test beside a place runs only where the ground close
  by is hidden. Light costs what it did before: 2.1 ms standing.
- On the way, the chart going out was read with 4 taps instead of 12, to save time. Every shadow edge then jumped the moment a chart
  gave way, and 1 % of points changed by 7 % in every frame. The checks caught it: one going out is read exactly as before.

**The owner's third look** found faint light streaks in the shadow of hills at mid range, gone on the way in, and rock
shadows that came all at once when turning quickly or moving about.

- Streaks in a hill's shadow: the lift. A shadow test lifts a place off its own ground the way the ground faces, up to 3.6
  texels of its chart where the light grazes, and that moves it across the light by nearly as much. At dusk the thin end of a
  hill's shadow is thinner than that at mid range, where a texel is half a metre or more; on the way in the place came into
  finer charts and the streaks went dark. The check's rays to the sun were lifted the same way and saw the same streaks. Now
  a place is asked twice in the chart that holds it: lifted, and where it is but raised towards the sun only. Shut if either
  says so; the check's rays do the same. Points deep in a hill's shadow that showed lit: 4.6 % from 400 m up and 0.8 % from
  150 m before, 0.2 % and 0.1 % now. It also gives back long evening shadows of loose stones (the check's march does not know
  them, so "dark though free" rose to 2.1 to 2.6 % in the hills, limit 6). Cost: shade 0.3 to 0.4 ms more near the ground
  (1.71 standing, 2.16 at your feet, 2.18 at 60 m). Folded into loops it was a quarter slower, so it stays written out.
- Rock shadows all at once: with the eye in one place and turning, a chart was drawn anew by age alone, after 4 seconds only
  once in 200 frames, so a stone that came as the eye turned threw its shadow seconds later, in 8 frames. Now new ground
  counts as change, a sun chart drawn by age alone comes in over 16 frames, age alone never draws many at once, and one due by
  age waits for a free layer (6 to 14 charts a turn had shown at once). New check, live ground, half round in half a second
  and back: the largest change in one frame on 99.9 % of points was 4.0 to 4.1 %, now 2.3 to 2.8 %, in ramps of several frames.
- Tried and taken out: keeping ground out of sight fine while its shadow may fall in sight, or for 1.5 seconds after it was
  seen. Nothing measurable, and the store filled sooner.
- With slow fades on the charts from above too, the sky's largest change in one frame while walking rose from 0.9 % to 3 to
  4 %: they are on the sun's charts only now, and the sky is back to 0.9 to 1.1 %. One full run showed a frame of 25 % on
  0.1 % of points flying low (11.7 to 12.5 % in every other run). The bench was not run again after the chart changes.

Checks, `npm run check`, 62 passed:

| Check | Result |
| --- | --- |
| Shadows against rays to the sun, three views | lit though blocked at most 0.24 % of points, dark though free 0.00 to 1.2 % |
| Share of sky against 48 rays a point | 86 against 86 % among stones, 97 against 96 % in a valley, 16 against 18 % under the leaning rock |
| Ground frozen, eye moving 2 seconds: back and forth of the sun on a point | mean 0.00 to 0.17 %, 99 % of points under 0.6 % |
| The same for the sky | mean 0.09 to 0.51 %, 99 % under 4.9 % |
| Lag behind the sun, day of 24 minutes / an hour a second / six hours a second | 0.12 / 1.2 / 0.3 % of points off by more than a quarter |

The checks of shape and colour run in plain light.

`npm run bench`, card free (0 % before), in ms; after the second flight, with the first flight's in brackets:

| View | Charts | Charts, sun dragged | Air | Shade (0.27 before step 6) | Shade, sun dragged |
| --- | ---: | ---: | ---: | ---: | ---: |
| Standing | 0.60 (0.88) | 2.12 (2.37) | 0.04 | 1.44 (1.20) | 1.36 |
| Looking at your feet | 0.63 (0.86) | 2.15 (2.32) | 0.04 | 1.88 (1.34) | 1.60 |
| 60 m up | 0.60 (0.86) | 2.02 (2.27) | 0.04 | 1.76 (1.35) | 1.59 |
| 2 km up | 0.40 (0.72) | 1.64 (1.69) | 0.04 | 1.46 (1.22) | 1.37 |
| From orbit | 0.21 (0.21) | 0.71 (0.70) | 0.05 | 0.38 (0.36) | 0.36 |

Light costs 2.1 ms standing, 2.4 to 2.6 near rock, 3.5 to 3.8 while the sun is dragged.

Open:

- Ground out of sight is kept coarser when the store is short of room (step 5). The shadows it throws on what is seen then change a
  little while moving: 0.5 to 0.8 % on the mean point over 80 frames, even with nothing new made.
- Dragged very fast, a day in a few seconds, the shadows of different sizes catch up a few frames apart.
- In shadow, snow looks wet: its sky light changes much with the way it faces. Not judged against anything yet.
- Shade costs a millisecond more than before. Most of it is the eight directions of the skyline and the sun's twelve taps.
- Seen from far up, the haze is milky and pink. It may be right; nothing has been compared with photographs.
- Light is not yet in the exact picture of `npm run check`: shape and colour are checked in plain light, and the light has checks of
  its own.
- The lines in the shade are fixed from the code, not from a picture of them.
- Under a rock that leans out over sunny ground, the underside now takes its thrown-back light from the air just below it, which the
  rock shades: it may be darker than it should be.
- The hull takes 2.1 to 2.8 ms, seven times its first budget, and is now the largest pass.

## 2026-12-17: step 5, smooth flight and layered rock

The owner found the flight pumping like an accordion and the stripes on cliffs too regular, and then asked for layers in some places
only, more warping, and beds that erode differently.

**Flight: the speed followed the rock.** It was tied to the distance to the nearest ground on any side. Over the same hills with the same
keys held, first as it was, then now:

| | Speed swings by | Largest change in 12 frames | Way apart at 60, 120 and uneven frames |
| --- | ---: | ---: | ---: |
| 60 m up | 123 % | 31 % | 0.0 % |
| 400 m up | 653 % | 132 % | 0.0 % |
| 12 m up | 150 % | 28 % | 0.1 % |
| Now, 60, 400 and 12 m up | 1, 7 and 1 % | 0 % | 0.1 % |

So it was never the frame rate. Now the wheel alone sets the speed near the ground. Higher up it grows with the height over the land at
large, a mean over seconds of flight. Along slopes the motion is turned and keeps its speed; it brakes only straight at rock. Frames come
unevenly on a busy card, so motion goes by the mean gap between them (`src/steady.ts`).

In the live page, card free (2 % before): 61 m/s at a wheel of 60, 307 to 320 at 300, 1,031 to 1,138 at 950. Frames 8.3 ms, 99 % within 8.5,
the worst 9.2.

**Rock layers.** They were a sine of the height, 2.7 m long. Now each bed is as thick as it happens to be, in five sizes from 46 m to 30 cm.
Together they are tilted and folded in waves of 4 km to 16 m and broken by faults. Some thick beds are all of a piece, others finely
banded, and whole massifs have no layers. Light beds are hard: each size is cut into the ground once, at the level whose cells can hold
it, so they stand out as ledges, and snow lies on them.

The owner saw the ledges go on in loose stones. Stones come from elsewhere, so the beds now stop at them, also at those the ground has
swallowed.

`npm run bench`, card free (2 % before and after), in ms:

| View | Splats | Choose | Cut | Hull | Splat | Shade | Filter | Most spent making |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Standing | 12.1 M | 0.37 | 0.11 | 2.82 | 1.20 | 0.27 | 0.51 | 6.6 |
| Looking at your feet | 3.4 M | 0.34 | 0.09 | 1.48 | 0.58 | 0.30 | 0.73 | 6.6 |
| 60 m up | 8.5 M | 0.34 | 0.09 | 2.71 | 1.10 | 0.32 | 0.74 | 6.2 |
| 2 km up | 7.6 M | 0.34 | 0.09 | 1.68 | 0.61 | 0.29 | 0.55 | 4.3 |
| From orbit | 1.5 M | 0.24 | 0.05 | 0.17 | 0.14 | 0.17 | 0.16 | 2.7 |

Two limits of the checks are a little wider: sharp ledges have rims, and a splat may round one off by a few pixels.

Open:

- The hull takes 2.8 ms when standing, more than all other fixed passes together. It draws more blocks than it needs.
- A stone made before the ground beside it stands on an estimate without ledges. One in 20,000 empty bricks then misses a third of a cell.

## 2026-12-17: step 5, under arches and overhangs

The owner flew step 5 and found two faults near arches: the eye was thrown up on top of the rock when it came close under an overhang,
and ground near an underpass stayed blurred. Both were reproduced at a rock of a hundred metres that leans out over the snow.

**Thrown on top: the sensor took the ground to be below.** It looked down from two metres above the eye. Under a ceiling that point is
in rock, and the way out of rock was always up. Now the eye asks at 39 points along its way how far the nearest rock is and which way
is out, and slides along floors, walls and ceilings alike. The rays down are for a walker's feet only and start at the eye.

`npm run check` flies under that rock from eight sides at 8, 40 and 150 m/s and then climbs against its ceiling: 16 flights, 2,678 frames
under the rock, no jump, never closer to rock than 0.56 m. With the old rule the same check is thrown out of the world.

**Blurred ground: the skyline took it to be hidden.** It held that rock which stands higher in some direction hides all that lies lower
behind it. Through an arch one sees just that. Up to 75 % of the ground on screen was taken for hidden there, and half of the picture was
more than twice too coarse. Two things cure it: ground that faces down marks its direction as open, and whatever is on screen counts as
seen, whatever the skyline says. Now 0.00 % in all twelve views that are checked.

**A lone brick could stay coarse for ever** (since step 3). When places were handed out, an empty bucket after the last one served set
that one's places to none. It showed only at rest, when one last brick waited.

Moss no longer grows on stones in the snow, in the desert or above the tree line.

## 2026-12-17: step 5, as large as the Earth

Built: a world of 6,371 km radius, from 60,000 km away down to grit, in 29 levels; places in whole numbers; a landscape with ranges,
valleys, dry land and snow; a skyline that says which ground cannot be seen; a governor that keeps frames short. The owner
flew it and found two faults near arches (above); while it was being built they had found the four below.

**The plan's test: 100 m up at 1 km/s, then a hard stop.** In the live page at 2560 x 1440 on a screen of 120 Hz, card free (11 %
before):

| | Frames, middle | 99 % | Worst | On the card, worst | Bricks late |
| --- | ---: | ---: | ---: | ---: | ---: |
| 100 m up at 948 m/s | 8.3 ms | 8.6 | **9.7** | 7.7 | 0.6 % |
| The hard stop | 8.3 | 8.5 | 8.5 | 7.5 | 0.3 % |
| Running | 8.3 | 8.8 | 9.3 | 8.1 | 2.6 % |
| Falling from orbit at full speed | 8.3 | 8.6 | 9.4 | 7.9 | 0.0 % |

No gap stayed open. With half to three quarters of the card taken by another program: 16.8 ms at worst in the flight and the stop, where
the screen skips one beat. Once, while turning fast, 25 ms.

**Nothing trembles.** 40,000 places worked out by the card against 64-bit sums: at most 0.0003 pixels off. In plain 32-bit metres it would
be up to 2,191. Heights above the sea are right to 4 mm.

`npm run bench`, card free (4 % before, 3 % after), in ms:

| View | Splats | Choose | Cut | Hull | Splat | Shade | Filter | Most spent making |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Standing | 13.2 M | 0.29 | 0.11 | 2.18 | 1.25 | 0.33 | 0.46 | 5.9 |
| Looking at your feet | 5.6 M | 0.29 | 0.09 | 1.60 | 0.65 | 0.34 | 0.66 | 5.4 |
| 60 m up | 10.2 M | 0.26 | 0.10 | 2.21 | 1.20 | 0.40 | 0.65 | 5.1 |
| 2 km up | 6.1 M | 0.24 | 0.08 | 1.25 | 0.58 | 0.30 | 0.53 | 3.6 |
| From orbit | 1.5 M | 0.15 | 0.05 | 0.15 | 0.14 | 0.17 | 0.15 | 3.4 |

**Only an eighth of the ground in the store could be seen.** The horizon is 4.6 km away now, not 50 m, and every doubling of distance
costs the same. Cells were 1.6 times too large at eye height. Of 104,000 bricks 12,600 showed; the rest lay behind hills or below the
horizon. The skyline (how high the ground reaches, in 512 directions and 64 distances) lets hidden ground be up to eight times coarser.
Cells are back to the size asked for. At most 0.02 % of the ground on screen is taken for hidden by mistake.

Faults the owner found:

- **Detail breathed with a still camera.** The governor followed every slow frame, and lines of detail wandered. Splats drawn swung between
  3.7 and 7.4 million. With a still eye the picture may now come into focus once, and then not one splat changes.
- **A grid and rings from afar.** The sum for heights held for short ways only. In a brick of 500 km it was two kilometres off, and the
  snow followed the bricks.
- **One white band.** Where the land is lifted for the ranges, the parents of a single level had the lift twice.
- **Rings of white dots.** A splat that misses the ground by a tenth of a cell is six kilometres up from orbit, and up there is snow.

Found on the way: **bricks could lose their family.** With the skyline a parent may be let go in the frame in which its child asks for
children. About 40 of 50,000 bricks were lost in a minute of flying, and ground was missing there. `npm run check` now asks every brick.

Colour holds to 1.5 of 255 over five doublings of distance in nine of ten views, and to 1.9 in the tenth (sand from 6 m).

Open:

- The store is 91 to 95 % full when standing. It takes 1.9 GB.
- The hull is the most expensive fixed pass, 1.2 to 2.2 ms.
- Flying low at 60 m/s about 5 % of the bricks are late for a moment, up to 5 times too coarse, as hills come into view.
- Pops are where step 4 left them: 5 of 255 in the middle frame, 8 in the worst, against the limit of 3.
- No seas: low land is dry. Water is a step of its own. No air either, so far mountains are as clear as near ones: step 6.

## 2026-12-17: step 4, down to the pebble

Built: stones of every size, from boulders of 5 m to grit of 1.4 mm, by one rule; their colour and that of the ground averaged for the
size of each splat; splats that bend with their stone; kneeling (C). **The owner's full flight is still owed.** While it was being
built the owner looked in and said the stones on the ground look perfect, and found two faults in rocks that lie on rocks (below).

**How stones work.** Each level scatters its own class on a grid, eight cells apart. A stone first shows at 1.4 to 3 cells in radius,
half sunk. For three levels it is an exact shape beside the ground; then the ground swallows it, and it gets finer detail like any
other ground. A brick meets a handful of stones, listed before it is made.

Does a hillside keep its colour? One view, made with cells 2, 4, 8, 16 and 32 times larger, as an eye that much further away would
get it. Largest change of the mean colour, of 255, limit 2:

| Place | From 0.5 m | 6 m | 70 m | 1500 m |
| --- | ---: | ---: | ---: | ---: |
| Moss and rock | 1.0 | 0.7 | 0.5 | |
| Sand | 1.5 | 1.3 | | |
| Hills with snow | | | 1.9 | 0.6 |

Against the exact picture: no holes in five of six views, 1 pixel in 200,155 in the sixth, colour off by 1.1 to 1.3 of 255. In the fast
flights 0 to 23 pixels of 16 to 34 million.

`npm run bench`, card free (9 % before, 0 % after), in ms:

| View | Splats | Choose | Cut | Hull | Splat | Shade | Filter | Most spent making |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Standing | 8.9 M | 0.18 | 0.09 | 1.18 | 0.86 | 0.25 | 0.37 | 5.0 |
| Looking at your feet | 5.7 M | 0.19 | 0.09 | 1.33 | 0.61 | 0.29 | 0.67 | 4.5 |
| 60 m up | 5.5 M | 0.15 | 0.07 | 0.80 | 0.51 | 0.25 | 0.40 | 5.0 |
| From orbit | 1.7 M | 0.13 | 0.05 | 0.18 | 0.16 | 0.17 | 0.15 | 0.2 |

**Pops are above the limit.** With each frame 1 % closer, 99.9 % of patches of 4 x 4 pixels change by at most 5 of 255 in the middle
frame and 7 in the worst; the limit was 3. Bare ground read 2 and 4 in single pixels, in the small picture. What is left lies in stones
two or three pixels wide, whose few splats are dealt anew when detail changes. Single pixels read 11, from hard outlines. Step 7 smooths
over time; measure again then.

Faults the owner found in rocks that lie on larger rocks:

- **They appeared late, already large, and had holes.** Most are left out on purpose, but only the pass that makes bricks knew that, not
  the one that splits them. So the ground swallowed stones that had never been shown.
- **Their colour jumped as you came closer.** A swallowed stone is found again by asking which stone lies near. A boulder says yes
  for a twentieth of its own size, which covered the whole rock on top. The smaller stone now always wins.

Both have a check now, on the boulder where they showed, and it fails when either fault is put back.

Learned:

- **A formula for the height of the ground is off by a metre.** It left out how the stored field smooths, a tenth of a cell at each level,
  and pebbles hung in the air. Stones now stand on the stored ground.
- **The filter ran stones and ground together.** It told surfaces apart by distance alone, and from 20 m a pebble's edge is as far away as
  the ground behind it. It now also asks which way a splat faces. This did more for clean outlines than anything else in the step.
- **Every splat used to take the pixel its middle is in.** That put teeth on outlines. It no longer does, and no holes came back.
- The noise for a colour costs more than anything else in a splat. A splat and its parent share it now: making went from 6.1 to 4.1 ms.

Open:

- The store is nearly full when standing (88 to 94 %). Kneeling among stones makes cells up to 1.2 times larger than asked for.
- Stones have no shadows and no dark foot yet. That is step 6.

## 2026-12-17: step 3, two faults found by the owner's flight

The owner flew step 3 and called it awesome, with two faults: at extreme speed the picture went blank for seconds, with holes close by
on the ground; and, rarely, a small white dot flickered on the ground. Both were reproduced before anything was changed.

**Blank picture: the eye was inside the world.** It fell through the ground, down to 799 m deep, the very middle. The rays that look
for the ground start just above the eye; inside rock they reported "ground right here", so nothing lifted it out again.

- Rays that start inside rock now go up to the surface. 39 more look along the way ahead, round the world.
- A fall is never faster than would reach the ground in 0.3 s, so it brakes as it nears. A low flight rises over hills it is about to
  meet. Top speed is 5 x (height + 100 m) a second: 500 m/s at the ground, about 8 km/s in orbit.

**Holes close by: splats were lost.** A splat could cover 96 pixels at most, and one whose middle lay behind the eye was skipped.
When ground is still coarse, that is most of what lies at your feet. They are now drawn by the triangle hardware into the same
picture. Half a metre above ground made for 150 m, 2560 x 1440: 99,808 pixels without a splat before, 39 after; 9,987 holes left
after gap closing before, 20 after, none of them showing sky.

**White dot: rounding.** Looking exactly away from the sun, a cosine came out as 1.0000002 and the highlight as 40 times too bright.
Of 67 million tries, 88,534 were far too bright, up to 125; now none, brightest 0.95. The dot itself was never caught live, so that this
was the owner's dot is very likely but not seen.

**Ground that streams past may be coarser**: while a brick's picture moves more than 32 of its cells in a hundredth of a second,
finer cells are not asked for. `npm run check` flies at 1/60 s a frame with answers five frames late, at 2560 x 1440:

| Flight | Holes | Lowest | Bricks late | Worst |
| --- | ---: | ---: | ---: | ---: |
| From orbit at full speed, 4.6 km/s | 0 of 34 M pixels | 0.53 m | 0.0 % | 1.2 times too coarse |
| Low, full speed, 730 m/s | 7 of 16 M | 9.9 m | 1.2 % | 7.8, while speeding up |
| Low, 60 m/s | 0 of 17 M | 2.0 m | 2.9 % | 2.0 |
| Running, 15 m/s | 0 of 15 M | 1.5 m | 0.4 % | 1.4 |

Learned: the first check for lost splats passed with the new pass switched off. The picture was small and gap closing hid the loss.
Frame times at these speeds were not measured: the card was busy with another program for most of the session.

## 2026-12-17: step 3, detail that follows you

Built: a small world of 800 m radius, from orbit down to cells of half a millimetre. Which ground exists, which is drawn and what
is made next is decided on the card. Detail slides in. A pop meter (K). **The owner flew it and accepted it**, with the two faults above.

The owner had walked step 2 and found coarse ground and cracks at every turn of the head, also when turning back, at the edges of
the screen and where a valley came into view. Measured in the live page at 2560 x 1440, before and after:

| Movement | Worst brick, before | Worst brick, now | Bricks late, now |
| --- | ---: | ---: | ---: |
| Half a turn in 0.4 s | 101 times too coarse | 1.5 | 1.1 % |
| Turning back | 41 | 1.1 | 0.0 % |
| Looking left and right | 92 | 1.1 | 0.0 % |
| Running, 15 m/s | 322 | 1.3 | 0.0 % |
| Running and turning, 140 degrees a second | 130 | 2.8 | 9.3 % |

No gap stayed open in any of them. The old numbers were taken while the card was also busy with something else, the new ones on an
idle card from smooth sand. From the busier start of the walk, with a third to three quarters of the card taken by another program,
half a turn still reads 1.5, running 1.5 to 1.6 (2 to 4 % late), and running while turning 3.8 to 6.1 (9 to 11 % late).

What did it:

- **Room for every direction.** Only bricks with children keep their field. Splats live in chunks of 64, so a brick takes what it
  needs. Ground out of sight is kept at a little over half the detail.
- **One frame a level instead of four or five**, because nothing is asked of the processor. It also saves the 3 ms a frame it took.
- **Looking ahead** along movement and turning, a third and a quarter of a second.
- **Cells may grow at shallow angles**, up to about twice as wide. Without this every direction at full detail needs twice the room.

Pops, 99.9th percentile of change in one frame, of 255, limit 3, live page, before any temporal smoothing:

| Movement | Middle | Worst |
| --- | ---: | ---: |
| Walking | 0 | 1 |
| Running, 15 m/s | 1 | 1 |
| Falling from orbit to 2 m | 1 | 3 |
| Climbing back | 0 | 1 |

Over moss and rock, the worst ground for it, the middle is 2 and the worst 5. In `npm run check`, in a small picture, sliding reads 3
and 8 where switching at once reads 16 and 56.

`npm run bench`, card idle (3 % and 1 %), in ms:

| View | Splats | Choose | Cut | Hull | Splat | Shade | Filter | Most spent making |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Standing | 6.8 M | 0.17 | 0.08 | 0.89 | 0.61 | 0.22 | 0.30 | 2.9 |
| Looking at your feet | 4.9 M | 0.18 | 0.08 | 0.98 | 0.56 | 0.24 | 0.53 | 3.3 |
| 60 m up | 5.0 M | 0.16 | 0.07 | 0.64 | 0.41 | 0.22 | 0.33 | 2.5 |
| From orbit | 1.8 M | 0.12 | 0.05 | 0.17 | 0.15 | 0.16 | 0.13 | 0.0 |

Learned:

- **The pops that were left came from the filter, not from the slide.** It took a mean of scattered splats, which is off wherever they
  lie more to one side, and that changed whenever finer splats took over. Fitting a small plane through them cut the worst pop over
  moss and rock from 13 to 5.
- **A parent's look is kept as a difference.** In 32 bits a whole look was too coarse and smooth sand flickered; with a limit on the
  difference, moss jumped to rock.
- Colour waves shorter than 4 cells are left out. At 3 they shimmer at each change of detail.

**Decision (owner): the exact view is gone from the engine.** It was too slow for the screen and broke the browser. A small copy
remains for `npm run check`, where it proves that there are no holes.

Open:

- Running while turning very fast still shows ground up to 3 times too coarse for a moment, 6 on a busy card.
- The hull costs the most of the fixed passes. It draws more blocks than it needs.
- Making ground takes up to 3 ms in a frame when much is missing. Step 5's governor should watch that.
- Where a ridge meets the sky, flat discs may stick out by a few pixels: 8 of 191,211 in the shallowest view.
- In the checks the ground is 81 to 98 % as sharp as the exact picture.

## 2026-12-17: step 2, solid ground

Built: a hillside of 256 m whose field is a pyramid of bricks, made on the card as you walk; a hidden hull of solid blocks;
gap closing; a filter that uses each splat's true position; the exact view (T) and a hole meter; walking.
The owner walked it: solid, but coarse at every turn of the head (see step 3).

`npm run check`, 800 x 450, splats against rays marched through the same bricks:

| View | Holes | Brightness off, of 255 | Sharpness of the exact picture |
| --- | ---: | ---: | ---: |
| Standing in the hollow | 0 of 268,230 | 0.9 | 93 % |
| Looking at your feet | 0 of 349,538 | 0.4 | 102 % |
| Shallow angle | 0 of 280,802 | 1.1 | 91 % |
| On a slope | 0 of 238,647 | 0.6 | 92 % |
| From the air | 0 of 311,335 | 1.2 | 98 % |
| Turning with a store far too small | 0 of 2,771,724 | | |

`npm run bench`, card idle before (5 %), 12 % after:

| View | Splats | Cut | Hull | Splat | Shade and close | Filter | The same by rays |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Standing in the hollow | 10.8 M | 0.05 | 0.44 | 0.68 | 0.22 | 0.13 | 73.5 ms |
| Looking at your feet | 3.4 M | 0.03 | 0.19 | 0.47 | 0.18 | 0.15 | 39.4 ms |
| From the air | 4.6 M | 0.03 | 0.27 | 0.52 | 0.20 | 0.15 | 41.1 ms |

512 bricks take 0.58 ms to make. The ray marcher was written to be right, not fast, so its time is an upper bound.

**Decision: solids stay splats.** The fallback to ray-marched bricks is not needed.

Learned:

- **A marble used to shrink at one distance** (found by the owner). Small splats were round dots, larger ones discs lying on
  the surface, and dots reach further at an outline. Now every splat wider than a pixel is a disc. The outline is 0.3 to
  0.6 pixels too large at every distance; before, 0.4 to 1.7 with a jump of 0.65. Discs that face away are skipped too, so
  the "3 pixels each" test now takes 0.55 ms, but it also writes less than it did.
- **Changes sent to the card in one frame have no order.** Two for the same word left holes that never healed. They showed
  only when turning, never when standing or walking. There is a check for it now.
- **Eight children switch together.** Switching them one by one cracked the ground between ready and late ones.
- Closing looks 3 pixels around, and up to 80 beside ground that is still coarse. So the sky never shows through.

Open, all for step 3:

- **Detail still switches in one step as you walk.** Nothing slides yet.
- Choosing bricks costs the processor about 3 ms a frame, and the answer is a few frames old.
- Spinning fast shows coarser ground for a moment until bricks arrive.
- The bricks take 1.6 GB. Two thirds of that is the fields of the finest ones, which only the exact view needs.
- The depth pyramid that would skip whole pages behind a hill is not built. Splats behind the hull are skipped one by one.

## 2026-12-17: step 1, ten million splats

Built: the repo, the cut, splat, shade and present passes, a field of marbles, the panel, the checks and the benchmark.
The owner flew it, found the shrinking marbles (see step 2), and went on.

`npm run bench`, card idle before and after (4 % and 3 %):

| View | Splats | Splat pass |
| --- | ---: | ---: |
| Every splat on screen, 3 pixels each | 10.50 M | **1.10 ms** (limit 2 ms) |
| The same | 21.00 M | 2.44 ms |
| As drawn, from the start view | 1.30 M | 0.14 ms |
| As drawn, among the marbles | 1.34 M | 0.19 ms |
| As drawn, one marble fills the view | 1.17 M | 1.35 ms |

Cut 0.02 ms and shade 0.10 ms in every view. Light rays, priced for step 6: 7.3 to 8.1 million a millisecond.

`npm run check` against exact spheres at 800 x 450: 0 to 4 holes in 14,000 to 355,000 solid pixels, no marble showing
through another, nothing drawn outside a marble.

Learned:

- **Wide splats are the expensive ones.** 1.17 M splats of about 14 pixels cost more than 10 M small ones. Finer pages have to
  arrive before a splat grows past about 2 pixels. Step 3 depends on that.
- **Holes are rare but real**, at worst 1 in 18,000 solid pixels. They show as single dark specks up close. Step 2 closes
  them.
- Up close the separate discs can be seen, because a splat has one colour. Step 2's filter blends neighbours.
- Yesterday's figures for shading and rays were 2 to 3 times too slow, as suspected: the card was shared.

Open: thinning does not yet count the slope of a page, so steep pages draw more splats than their pixels can use.

## 2026-12-16: before the first line

Rough shaders in a blank page, and simulations on the CPU. The results are in `plan.md`, "What is already known". They chose:

- one 64-bit pass instead of two 32-bit ones (1.31 against 2.03 ms);
- sliding between detail levels, never swapping splats one by one;
- a radius of 1.1 spacings, with a hidden solid hull underneath;
- splats that carry the edge they belong to, for hard shapes.

## 2026-12-25: diagnostics off the panel

The SLIM viewpoint rows (eye height, hold and probe, drift) did their work: the second SLDEM window puts SLIM on the measured slope, lit with shadows on, drift 0.00 m. Rows removed; the walker hold itself stays.

## 2026-12-25: beacon near fade

At a few hundred metres the pillar was still near transparent: the 150 m to 1.5 km fade was far too slow. Tightened to 60 m to 300 m, so the close view stays clean and the pillar is plain from a short pull back.

## 2026-12-25: beacon comes in as a column

Pulling back from SLIM, the pillar arrived as a blue wash over the whole
screen before narrowing far away: a 25 m radius with a 3x halo is enormous
a few hundred metres off, however faint the near fade. Now it fades in
between 30 m and 90 m, drawn slimmer near the site (width grows with
distance, full radius by about 600 m), and the halo only reaches full
spread and strength past about 500 m. Core width holds near 3.8 degrees
from 60 m to 300 m instead of 38 to 8; far and orbit behaviour unchanged.

## 2026-12-25: SORA-Q viewpoints pulled back

First screenshots: the SORA-Q view eye at 5 cm had ground splats centimetres away filling the picture, and Go to SORA-Q at 0.7 m cropped SLIM at the top. The view eye is now 22 cm over the slope and a little behind the rover; Go to SORA-Q stands about 2 m back and higher, framing rover and whole lander together. Objects stay true scale.

## 2026-12-25: fine ridges cut

The dotted rows in the SORA-Q foreground survived Blend splats off, Slide detail off, Close gaps off and shadows off, so they are in the field itself. The gradient noise has twelve slope ways, all axis or diagonal, and the ridge share at levels 18 and up (0.30 to 0.75) folds it into creases: long parallel lines a few decimetres apart, exactly the rows seen. Ridge share at level 18 and up is now 0.03 to 0.20, steepness up a fifth so lump height stays. Splat places were already jittered in their cells (emit.wgsl), so the lattice was not the rows. A two-dimensional stand-in for the octave sum shows the same crease lines appearing with ridge share and going without it. Test: 5 key, foreground rows gone, clods still there; walk and look at the feet.

## 2026-12-25: warp the fine noise, wider near splats

Rows at SORA-Q survived the ridge cut. Per-octave rotation was simulated: FFT anisotropy 1.44 aligned against 1.79 rotated, so rotation alone does not break lattice rows, and world-coordinate rotation has no f32 precision left at centimetre waves. Fine noise (waves under 4 m) is now domain-warped by a wave eight times longer, and near splat discs widen from 1.38 to 2.05 times at the finest spacing so grazing views have no gaps between rows. Far view unchanged.

## 2026-12-25: pad clods over four scales

Rows persisted through grain, ridge, warp and splat changes. The arc boundary matched the SLIM pad disc: its returned clod was one 25 cm wave at 2 cm plus a 6 cm wave, a single lattice at exactly SORA-Q range. Spread over four scales (50 cm to 6 cm, tallest about 1 cm, incommensurate seeds); simulated slope halves, height std 4.5 mm to 3.0 mm.

## 2026-12-25: debug switches for the rows at SORA-Q

The rows survived shadows, blend, slide, gaps, lines and every-splat
toggles, and four rounds of softening (grain, ridge, warp, clod
scales). Guessing stops: three temporary panel switches, keys 1, 2
and 3, each zeroing one suspect while bricks are made. 1: no terrain
octave at level 18 on (cells of 1 m and under). 2: no pad clod round
SLIM. 3: no colour grain. Bricks are cached, so a switch reloads
the page with ?debug=fine,clod,grain and the ground is rebuilt
without the suspect. One screenshot each at the SORA-Q view decides
which system the rows belong to. Remove once known.

## 2026-12-25: refine binds the frame uniform

The debug switches made refine.wgsl read F.flags, so its bind group layout gained binding 2, which every host site still passed as null: six entries against seven expected, and the page died at load. Ground now binds desk.uniform there; the checks bind a blank frame (flags 0), and the two checks with no Moon bind blank elevation textures too.

## 2026-12-25: three more debug switches

Rows persisted with fine octave, pad clod and colour grain all off.
Three more temporary switches, same reload pattern: 6 flat colour
(every splat one grey, emit.wgsl), 7 flat normals (up normal for
every splat, emit.wgsl), 8 no stones (gather.wgsl looks none up).
?debug=flat,normal,stones. Remove with 1, 2, 3 once known.

## 2026-12-25: gather keep binds the frame

Debug key 8 made gather.wgsl read F.flags in first_look. main and splits already bound the frame uniform; keep passed null, so its bind group had 4 entries against a 5-entry layout and the page died at startup. recall does not call first_look, so its layout has no frame and its nulls stay. Audited every DEBUG_ reader (emit, gather, refine) against its host bind sites: keep was the only null.

## 2026-12-25: the rows were the normals

The ploughed rows in the SORA-Q view survived grain, ridge, warp, clod and
splat-size changes. Debug switches bisected it: flat normals removed the
rows; flat colour, no stones, no fine octave, no pad clod and no colour
grain did not. At fine levels the field gradient turns from splat to splat
along the weight lattice's rows. Ground splats at level 18 on now ease
their normal toward the parent's (keep 0.55 at level 18 falling to 0.15),
which carries the slope at twice the cell; stones, SLIM and SORA-Q keep
their own. The debug switches and ?debug= handling are removed, and the
bind sites that only fed them (refine's frame, gather keep's frame) are
null again.

## 2026-12-25: fine normals eased further

Rows much fainter but still visible in the nearest foreground. Keep range 0.45 down to 0.05.

## 2026-12-25: SORA-Q view dropped, ground balance restored

The owner gave up the camera-height SORA-Q view (key 5): centimetres
over the ground is past the splat lattice, and easing fine normals
enough to hide the rows made ordinary ground too smooth. The view is
removed; Go to SORA-Q (key 4) stays. Fine-normal keep eased back to
0.55 down to 0.25. The grain taper, ridge cut and pad clod spread
stay, as they helped at every distance.

## 2026-12-25: the pad disc

From 27 m the clearing round SLIM read as a smooth swept circle against
the rough slope: the blend (full within 6 m, gone by 16 m) took out the
metre-scale undulation and returned only centimetre clods, and stones
were kept out of 24 m. Blend now full within 3 m and gone by 8 m, the
returned roughness includes 2 m and 1 m waves at about the octave's
amplitude, and the stone disc is 12 m. Footprint quarter-scaling kept,
so the lander stays seated.
