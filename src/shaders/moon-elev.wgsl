// WHY: the measured Moon's shape. Elevation from NASA's CGI Moon Kit
// (SVS 4720): LOLA gridded elevation rel. to the 1737.4 km sphere.
// Credit: NASA/Goddard Scientific Visualization Studio (Ernie Wright),
// LRO LOLA instrument team. See MOON.md for sources and limits.
// r16sint, half-metres, equirectangular (lon -180..180, lat 90..-90),
// sampled by hand so no float-filtering feature is needed. Binding 11:
// the ground passes already use 0-10.

@group(0) @binding(11) var moon_elev : texture_2d<i32>;
// SLDEM2015 windows (512 px/degree, about 59 m/px; LOLA merged with
// Kaguya Terrain Camera, Barker et al. 2016), bindings 14 and 15
// (12-13 are the colour in moon-colour.wgsl). Credit: NASA LOLA team and
// JAXA SELENE/Kaguya team, via the PDS LOLA node. See MOON.md. Two
// windows stand for now, over Copernicus and over SLIM's landing site;
// the bounds are a small table so a streamed set can take their place.
@group(0) @binding(14) var moon_tile : texture_2d<i32>;
@group(0) @binding(15) var moon_tile_slim : texture_2d<i32>;

const TILE_SIZE = 2048;                     // 4 x 4 degrees at 512 px/degree
// West and north edges of each window, degrees east and north.
const TILE_WEST = array<f32, 2>(-22.1015625, 23.251953125);
const TILE_NORTH = array<f32, 2>(11.6015625, -11.31640625);

const MOON_ELEV_SIZE = vec2i(5760, 2880);   // the full ldem_16 grid (16 px/deg, about 1.9 km/px)

// Measured elevation in metres above the reference sphere, bilinear.
fn moon_elevation(dir: vec3f) -> f32 {
    let at = moon_uv(dir) * vec2f(MOON_ELEV_SIZE) - 0.5;
    let base = floor(at);
    let f = at - base;
    var sum = 0.0;
    for (var j = 0; j < 2; j++) {
        for (var i = 0; i < 2; i++) {
            let x = ((i32(base.x) + i) % MOON_ELEV_SIZE.x + MOON_ELEV_SIZE.x) % MOON_ELEV_SIZE.x;
            let y = clamp(i32(base.y) + j, 0, MOON_ELEV_SIZE.y - 1);
            let w = select(1.0 - f.x, f.x, i == 1) * select(1.0 - f.y, f.y, j == 1);
            sum += w * f32(textureLoad(moon_elev, vec2i(x, y), 0).x);
        }
    }
    return sum * 0.5;       // stored in half-metres
}

// SLDEM2015 elevation in metres and how much to trust it here: full inside
// the window, fading to nothing over the outer 0.12 degrees so the seam
// with the global grid is a slope, not a step. Outside, weight 0.
fn tile_elevation(tex: texture_2d<i32>, west: f32, north: f32, dir: vec3f) -> vec2f {
    let uv = moon_uv(dir);
    let lon = (uv.x - 0.5) * 360.0;
    let lat = (0.5 - uv.y) * 180.0;
    let local = vec2f((lon - west) / 4.0, (north - lat) / 4.0);
    if (any(local < vec2f(0.0)) || any(local > vec2f(1.0))) { return vec2f(0.0, 0.0); }
    let edge = min(min(local.x, 1.0 - local.x), min(local.y, 1.0 - local.y));
    let trust = smoothstep(0.0, 0.03, edge);
    let at = local * f32(TILE_SIZE) - 0.5;
    let base = floor(at);
    let f = at - base;
    var sum = 0.0;
    for (var j = 0; j < 2; j++) {
        for (var i = 0; i < 2; i++) {
            let xy = clamp(vec2i(base) + vec2i(i, j), vec2i(0), vec2i(TILE_SIZE - 1));
            let w = select(1.0 - f.x, f.x, i == 1) * select(1.0 - f.y, f.y, j == 1);
            sum += w * f32(textureLoad(tex, xy, 0).x);
        }
    }
    return vec2f(sum * 0.5, trust);       // stored in half-metres
}

// Whichever window holds the point; they do not overlap, and outside
// both the trust is 0 and the global grid stands.
fn moon_tile_elevation(dir: vec3f) -> vec2f {
    let first = tile_elevation(moon_tile, TILE_WEST[0], TILE_NORTH[0], dir);
    if (first.y > 0.0) { return first; }
    return tile_elevation(moon_tile_slim, TILE_WEST[1], TILE_NORTH[1], dir);
}
