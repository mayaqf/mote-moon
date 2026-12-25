// WHY: SLIM, JAXA's lander, standing where it landed: 13.3160 S, 25.2510 E
// by Shioli crater (NASA LRO team estimate, via JAXA). It is one more solid
// in the density field, unioned in refine.wgsl like a swallowed stone, so
// light, shadow, charts and the walker's feet all treat it as ground that
// happens to be gold. True scale: about 2.7 m wide, 1.7 m thick, 2.4 m
// tall (JAXA press briefing, 2024-12-26), so from orbit it is not there.
//
// The final attitude is an approximation of the published one: almost
// vertical, main engines up, solar panel facing west, nose down after the
// two-step landing went over too far (JAXA, 2024-01-25; the LEV-2 SORA-Q
// photograph). Here that is a box leaning 14 degrees, panel on its west
// face, engine bells on top. The exact lean and heading are not published
// to the degree. The ground is the SLDEM2015 window now (moon-elev.wgsl):
// it reads -912.4 m at the site, where LRO puts the lander at -912 m and
// the 1.9 km LOLA grid read -1019 m, smoothing the crater slope away. The
// base is sunk a little into that measured slope, which falls to the
// south at about 7 degrees (0.13 of rise to the north, next to none to
// the east, over a 100 m baseline in the window).

// Centre of the site on the drawn surface, in steps of 1/256 m.
const SLIM_AT = vec3i(391254275, -102387306, -184535843);   // -912.4 m, the SLDEM2015 height at the site
// East, north and up at the site, in world axes (north +y, near side +x,
// east towards -z, as moon_uv in field.wgsl).
const SLIM_EAST  = vec3f(-0.42658, 0.0, -0.90445);
const SLIM_NORTH = vec3f(0.20831, 0.97311, -0.09825);
const SLIM_UP    = vec3f(0.88013, -0.23032, -0.41512);
const SLIM_LEAN  = 0.244;       // radians, top tipped east, nose down west
const SLIM_RISE_EAST = 0.0;     // measured slope at the site, rise over run
const SLIM_RISE_NORTH = 0.13;   // about 7 degrees, falling to the south

// Where a place lies round the lander, metres east, north and up of the
// site, in the lander's own leaning frame.
fn slim_local(off: vec3f) -> vec3f {
    let p = vec3f(dot(off, SLIM_EAST), dot(off, SLIM_NORTH), dot(off, SLIM_UP));
    let c = cos(SLIM_LEAN);
    let s = sin(SLIM_LEAN);
    return vec3f(c * p.x - s * (p.z - 0.6), p.y, s * p.x + c * (p.z - 0.6) + 0.6);
}
fn box_at(p: vec3f, centre: vec3f, half: vec3f) -> f32 {
    let q = abs(p - centre) - half;
    return length(max(q, vec3f(0.0))) + min(max(q.x, max(q.y, q.z)), 0.0);
}
fn limb_at(p: vec3f, a: vec3f, b: vec3f, r: f32) -> f32 {
    let ab = b - a;
    let t = clamp(dot(p - a, ab) / dot(ab, ab), 0.0, 1.0);
    return length(p - a - ab * t) - r;
}
// Distance to the lander in metres, and which part is nearest:
// 0 body in gold foil, 1 solar panel, 2 engines and legs in bare metal.
fn slim_shape(p: vec3f) -> vec2f {
    var best = vec2f(box_at(p, vec3f(0.0, 0.0, 0.95), vec3f(0.85, 1.35, 1.20)), 0.0);
    let panel = box_at(p, vec3f(-0.88, 0.0, 1.00), vec3f(0.04, 1.18, 1.02));
    if (panel < best.x) { best = vec2f(panel, 1.0); }
    // The two main engines, bells up, as they ended.
    for (var k = 0u; k < 2u; k++) {
        let y = select(-0.58, 0.58, k == 1u);
        let bell = limb_at(p, vec3f(0.0, y, 2.05), vec3f(0.0, y, 2.42), 0.21);
        if (bell < best.x) { best = vec2f(bell, 2.0); }
    }
    // Legs with their crushable feet, splayed as landed; the front pair
    // took the second step and lies flatter.
    for (var k = 0u; k < 4u; k++) {
        let sx = select(-1.0, 1.0, (k & 1u) == 1u);
        let sy = select(-1.0, 1.0, k > 1u);
        let leg = limb_at(p, vec3f(0.55 * sx, 1.05 * sy, 0.25), vec3f(1.05 * sx, 1.55 * sy, -0.30), 0.09);
        if (leg < best.x) { best = vec2f(leg, 2.0); }
    }
    // A dish and the camera box on the east face, for the silhouette.
    let dish = limb_at(p, vec3f(0.85, -0.70, 1.55), vec3f(1.12, -0.70, 1.72), 0.26);
    if (dish < best.x) { best = vec2f(dish, 2.0); }
    let camera = box_at(p, vec3f(0.92, 0.75, 0.55), vec3f(0.14, 0.30, 0.24));
    if (camera < best.x) { best = vec2f(camera, 0.0); }
    return best;
}
// The same, asked from a place in steps. Far away it is a plain large
// number, so callers can ask without first proving nearness.
fn slim_at(steps: vec3i) -> vec2f {
    let off = vec3f(steps - SLIM_AT) * STEP;
    if (dot(off, off) > 64.0) { return vec2f(8.0, 0.0); }
    return slim_shape(slim_local(off));
}

// SORA-Q (LEV-2), the 80 mm ball that photographed SLIM: JAXA, TOMY,
// Sony and Doshisha University, about 228 g, two cameras. Stowed it is
// a sphere 80 mm across; on the surface the two hemispherical shells
// open as eccentric wheels, with a camera head and a tail stabiliser
// between them. One returned image was taken about 5.08 m from the
// lander (JAXA's later analysis); its exact resting place is not
// published, so it stands here 5 m south-west of SLIM, the side the
// photograph was taken from, facing the lander. That place is an
// estimate, the size is not: at true scale it is a point from the
// SLIM viewpoint and only reads as a rover within a metre or so.
// Parts: 3 body in pale grey, 4 wheels, head and tail in dark grey.
const SORAQ_EAST = -3.54;        // metres east of the site: 5 m away,
const SORAQ_NORTH = -3.54;       // south-west, down the measured slope
fn soraq_shape(off: vec3f) -> vec2f {
    // Local frame: x towards SLIM (north-east), y across, z up from
    // the slope plane under the rover.
    let e = dot(off, SLIM_EAST) - SORAQ_EAST;
    let n = dot(off, SLIM_NORTH) - SORAQ_NORTH;
    let plane = SLIM_RISE_NORTH * SORAQ_NORTH;
    let z = dot(off, SLIM_UP) - plane;
    let p = vec3f((e + n) * 0.70711, (n - e) * 0.70711, z);
    // The two wheel shells, 80 mm across, opened either side.
    var best = vec2f(length(vec3f(p.x, abs(p.y) - 0.032, p.z - 0.038) * vec3f(1.0, 2.2, 1.0)) - 0.040, 4.0);
    // The body between them, and the camera head at the front.
    let body = box_at(p, vec3f(0.0, 0.0, 0.040), vec3f(0.030, 0.024, 0.026));
    if (body < best.x) { best = vec2f(body, 3.0); }
    let head = box_at(p, vec3f(0.034, 0.0, 0.052), vec3f(0.014, 0.018, 0.016));
    if (head < best.x) { best = vec2f(head, 4.0); }
    // The tail stabiliser, trailing down behind.
    let tail = limb_at(p, vec3f(-0.025, 0.0, 0.045), vec3f(-0.075, 0.0, 0.004), 0.007);
    if (tail < best.x) { best = vec2f(tail, 4.0); }
    return best;
}
fn soraq_at(steps: vec3i) -> vec2f {
    let off = vec3f(steps - SLIM_AT) * STEP;
    if (dot(off, off) > 64.0) { return vec2f(8.0, 3.0); }
    return soraq_shape(off);
}
