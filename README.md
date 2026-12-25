# mote-moon

[![SLIM at sunset](assets/media/mote-moon-demo.jpg)](assets/media/mote-moon-demo.mp4)

*Orbit to the regolith, and SLIM at sunset: click the picture for the video.*

The real Moon, drawn by [mote](https://github.com/3merillon/mote): a WebGPU
engine that makes whole worlds as Gaussian splats straight from a density
field, with no training and no ground meshes. This fork replaces mote's
procedural Earth with measured lunar data, so you can fly from orbit, where
the maria sit in their true places, down to the regolith at your feet.

Elevation comes from NASA's LOLA gridded data and colour from the
Hapke-normalized LROC WAC mosaic, both from the
[CGI Moon Kit](https://science.nasa.gov/svs/cgi-moon-kit/) (SVS 4720),
with two windows of SLDEM2015 at about 59 m/px (LOLA merged with JAXA's
Kaguya Terrain Camera stereo) over Copernicus and SLIM's landing site.
There is no atmosphere: black sky, hard sunlight, shadows with nothing to
fill them. You start above Copernicus crater (9.6N, 20.1W) in afternoon
light. JAXA's SLIM lander stands at its landing site by Shioli crater at
true scale; press Y to fly to it. SORA-Q, the 80 mm ball rover that photographed it, stands 5 m away at true scale too (key 4). A pillar of light marks the site so it
can be found on the way down (Q turns it off); it is a marker, not a
thing on the Moon.

> Needs desktop Chrome or Edge 157 or newer and a strong WebGPU card
> (several GB of VRAM). Firefox, Safari and phones cannot run mote yet.

## Run it

Needs Node 24 or newer to build.

```sh
npm install
npm run dev        # then open http://localhost:5200
npm run build      # typecheck + production build into dist/
npm run check      # upstream checks; needs real Chrome on a real card
```

## How real is it?

As real as the data, and no further. The prototype carries colour at
8192x4096 (about 1.3 km/px) and elevation at 16 px/degree (about
1.9 km/px), except inside the two SLDEM2015 windows at 512 px/degree
(about 59 m/px), so craters smaller than a couple of kilometres outside
those windows, and all detail below the data, are procedural
regolith: plausible, invented, and tuned towards Apollo
photographs (powder, sparse angular rocks, true albedo near 0.16 for the
highlands and 0.05 for the maria). The colour mosaic is filled beyond about
+/-70 degrees latitude, and the time control still runs a day in 24 minutes
where a real lunar day is 29.5 Earth days.

[MOON.md](MOON.md) has the full account: data files and how they were
converted, what changed against upstream, the limits, and the next
resolution tiers (streaming more SLDEM2015 windows, 64 px/degree
elevation and 16k colour).

## Credit and licence

- Engine: [mote](https://github.com/3merillon/mote) by 3merillon, MIT (see
  [LICENSE](LICENSE)). The live original is at [mote.gs](https://mote.gs).
- Moon data: NASA/Goddard Scientific Visualization Studio (Ernie Wright) and
  the LRO LROC and LOLA instrument teams, via the CGI Moon Kit; the
  SLDEM2015 windows are NASA LOLA and JAXA SELENE/Kaguya, via the PDS
  LOLA node (Barker et al. 2016).
