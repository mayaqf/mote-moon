// WHY: a pillar of light over SLIM, so the site can be found from orbit
// and on the way down. It is a marker, not a thing on the Moon: nothing
// stands there, so it is not in the density field, casts no shadow, and
// the walker's feet never meet it. Each pixel asks how close its ray
// passes to the pillar's axis and adds that much light, behind whatever
// ground the pixel already shows. Near the lander it fades out, so the
// close view stays the real one. Panel switch "SLIM beacon" (Q), on by
// default; MOON.md says plainly that it is invented.

// The site, metres from the world's middle: SLIM_AT in slim.wgsl, in
// metres. Half a metre of rounding is nothing at the pillar's width.
const BEACON_AT = vec3f(1528337.0, -399950.4, -720843.1);
const BEACON_UP = vec3f(0.88013, -0.23032, -0.41512);   // straight up at the site, as SLIM_UP
const BEACON_WIDE = 25.0;        // metres, the pillar's own radius
const BEACON_TALL = 350000.0;    // metres, where it has faded away: tall enough to read from orbit
const BEACON_COLOUR = vec3f(0.30, 0.75, 1.0);   // a colour the Moon does not make

// Light the pillar adds along a ray from the eye. `far` is how far the
// ground this pixel shows lies, metres, or a huge number for sky: ground
// in front of the pillar hides it, as it should.
fn beacon_glow(view: vec3f, far: f32) -> vec3f {
    if ((F.flags & (SLIM_BEACON | PLAIN_LIGHT)) != SLIM_BEACON) { return vec3f(0.0); }
    // The base as seen from the eye. F.middle is the world's middle from
    // the eye, good to half a metre, which is plenty here.
    let base = BEACON_AT + F.middle;
    let away = length(base);
    // Close in, no pillar: at the viewpoint 12 m off it would wash over
    // the lander. It comes in between 30 m and 90 m as the eye draws
    // back, narrow enough by then to read as a column, not a wash.
    let near_fade = smoothstep(30.0, 90.0, away);
    if (near_fade <= 0.0) { return vec3f(0.0); }
    // Closest approach of the ray to the axis, a segment from the ground
    // to BEACON_TALL. Solve for the pair of nearest points, then hold the
    // height on the axis inside the segment.
    let b = dot(view, BEACON_UP);
    let d = dot(view, base);
    let e = dot(BEACON_UP, base);
    let denom = max(1.0 - b * b, 1e-6);
    var high = clamp((b * d - e) / denom, 0.0, BEACON_TALL);
    var along = max(d + b * high, 0.0);
    high = clamp(b * along - e, 0.0, BEACON_TALL);
    along = max(d + b * high, 0.0);
    if (along <= 0.0 || along > far + BEACON_WIDE) { return vec3f(0.0); }
    let miss = length(view * along - (base + BEACON_UP * high));
    // Near the site the pillar is drawn slimmer than its own radius:
    // 25 m across a few hundred metres away fills the screen. The width
    // grows with distance, reaching the full radius by about 600 m.
    // Never thinner than a couple of pixels, or from orbit it is not
    // there at all.
    let slim = min(BEACON_WIDE, max(2.0, away * 0.04));
    let wide = max(slim, along * 1.6 / F.focal);
    let core = exp(-(miss / wide) * (miss / wide));
    // The halo is the wash: close in it is narrower and fainter, and
    // only reaches its full spread and strength past about 500 m.
    let halo_wide = wide * (1.5 + 1.5 * clamp(away / 500.0, 0.0, 1.0));
    let halo = exp(-(miss / halo_wide) * (miss / halo_wide));
    let halo_light = 0.16 * clamp((away - 60.0) / 440.0, 0.0, 1.0);
    // Bright at the ground, gone by the top. The fall is spread over
    // the whole height, so from orbit the pillar is a line of light
    // some 350 km long, brightest where it meets the ground, and no
    // brighter anywhere than it was when it stood 12 km tall.
    let fade = exp(-high / 120000.0) * (1.0 - smoothstep(BEACON_TALL * 0.6, BEACON_TALL, high));
    return BEACON_COLOUR * (core * 0.55 + halo * halo_light) * fade * near_fade;
}
