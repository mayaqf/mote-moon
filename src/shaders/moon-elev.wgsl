// WHY: the measured Moon's shape. Elevation from NASA's CGI Moon Kit
// (SVS 4720): LOLA gridded elevation rel. to the 1737.4 km sphere.
// Credit: NASA/Goddard Scientific Visualization Studio (Ernie Wright),
// LRO LOLA instrument team. See MOON.md for sources and limits.
// r16sint, half-metres, equirectangular (lon -180..180, lat 90..-90),
// sampled by hand so no float-filtering feature is needed. Binding 11:
// the ground passes already use 0-10.

@group(0) @binding(11) var moon_elev : texture_2d<i32>;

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
