// WHY: the measured Moon's colour. The Hapke-normalized LROC WAC mosaic
// from NASA's CGI Moon Kit (SVS 4720): its lighting is already removed, so
// the engine's own sun does not shade it twice. Credit: NASA/Goddard
// Scientific Visualization Studio (Ernie Wright), LRO LROC instrument team.
// See MOON.md. rgba8unorm-srgb, equirectangular. Bindings 12-13.

@group(0) @binding(12) var moon_colour : texture_2d<f32>;
@group(0) @binding(13) var moon_sampler : sampler;

// The mosaic is stretched for display: its mean is about 0.75 in sRGB, some
// 0.53 in linear light, where the Moon's mean albedo is near 0.12. Scaled by
// this, bright highland near Copernicus reads about 0.16 and a mare about
// 0.05, which is what the ground should be. Orbit exposure makes up the rest
// (exposureFor in src/gpu/air.ts), so the maria stay readable from far out.
const ALBEDO_SCALE = 0.25;

// Measured albedo in linear light.
fn moon_albedo(dir: vec3f) -> vec3f {
    return textureSampleLevel(moon_colour, moon_sampler, moon_uv(dir), 0.0).rgb * ALBEDO_SCALE;
}
