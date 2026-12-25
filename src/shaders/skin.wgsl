// WHY: colour and roughness of a splat, for the size of its cell. What is too small to show is not left out
// but averaged in, so a hillside keeps its colour from a hand's breadth away to orbit.

struct Skin { colour : vec3f, rough : f32 }

const STONE_SHADE = 0.85;
const STONE_GRAIN = 0.25;       // grain on a stone, over the ground colour's own: more doubled it into dots close up       // a bed of stones too small to see is this much darker than flat ground: they lean
const UNEVEN_SOIL = 0.0020;     // light lost to each level of waves too fine to show
const UNEVEN_ROCK = 0.0100;
const UNEVEN_LAND = 0.82;       // the same for hills and mountains, times the square of their steepness
fn light_lost(drawn: u32, relief: f32, rock: f32) -> f32 {
    var lost = f32(DEEPEST - max(drawn, 13u)) * mix(UNEVEN_SOIL, UNEVEN_ROCK, rock);
    for (var k = drawn + 1u; k <= 13u; k++) {
        let steep = steepness(k, relief, 0.0, 1500.0).x;
        lost += UNEVEN_LAND * steep * steep;
    }
    return lost;
}

fn stone_tint(t: f32) -> vec3f {
    // Moon: a narrow band of greys near the ground's own tone, so a stone
    // reads by its shape and shadow, not by being near black on white soil.
    let grey = mix(vec3f(0.125, 0.122, 0.118), vec3f(0.200, 0.195, 0.188), t);
    return grey * mix(vec3f(1.03, 1.0, 0.97), vec3f(0.97, 1.0, 1.03), fract(t * 7.31));
}

// How much of the ground is bare of stones too small to show: for the brick's level, and for its parent's.
fn bare_of(place: Place, spot: Spot, land: Land, level: u32) -> vec2f {
    let own = stone_grounds(place.rock.x, place.sand, place.snow);
    let elder = stone_grounds(place.rock.y, place.sand, place.snow);
    var bare = vec2f(1.0);
    for (var size = max(BIGGEST, level); size <= SMALLEST; size++) {
        let kinds = stone_kinds(size);
        var share = vec2f(dot(kinds, own), dot(kinds, elder));
        // Their patches are wider than they are, and show a little longer.
        let keep = kept(64.0 * cell_size(size), cell_size(level));
        if (keep.x > 0.0) { share *= mix(vec2f(1.0), vec2f(patch_of(select(0.0, land.patch_, size == level) + rest(spot, land, PATCH_BITS - size, 400u + size))), keep); }
        let covered = 1.0 - COVERS * min(share, vec2f(1.0));
        bare *= vec2f(select(1.0, covered.x, size > level), covered.y);
    }
    return bare;
}

// The ground alone. For a splat itself `k` is 0, for its parent's look 1. Classes up to `drawn` are shapes of their own.
// `mossy`: how much moss there is on stones, and how the ground lies, for `skin`.
struct Lie { colour : vec3f, mossy : f32, grain : f32, level : f32 }
fn lie_of(place: Place, k: u32, bare: f32, n: vec3f, drawn: u32) -> Lie {
    let rock = place.rock[k];
    let level = dot(n, place.up);
    var colour = ground_colour(place, n, k);
    // A bed of stones too small to show is the local ground, darkened: an
    // absolute grey would lighten a mare and darken the highlands.
    colour = mix(colour * STONE_SHADE, colour, mix(1.0, bare, smoothstep(0.55, 0.75, level)));
    // Waves too fine to show tilt the ground this way and that, which costs a little light at every level.
    colour *= exp(-light_lost(drawn, place.relief, rock));
    let mossy = 0.0;    // Moon: nothing grows on the stones
    return Lie(colour, mossy, place.grain[k], level);
}

// And what stones it has. q in cells of the brick. `on` is the stone this splat belongs to; `some`, the bits of those that may
// lie near: `touching`, stones.wgsl. The ground's colour is worked out before: all it depends on would lie idle here.
fn skin(list: u32, some: vec2u, ground: Lie, q: vec3f, n: vec3f, drawn: u32, on: i32) -> Skin {
    var r = Skin(ground.colour, 0.96);   // Moon: rough regolith
    // Which stone is this? One with a shape of its own is known. Those the ground has swallowed are asked
    // whether they lie close by and face the same way. A large one says so of all that stands on it, so the
    // smaller stone always goes over the larger: else a rock on a boulder would take on the boulder's colour.
    if (on >= 0) { return slim_paint(list, q, paint(r, list, on, 1.0, ground)); }
    var over = vec2i(-1);       // the smallest that says yes, and the next
    var weight = vec2f(0.0);
    var size = vec2u(0u);
    for (var part = 0u; part < 2u; part++) {
        let count = select(lists[list].near, lists[list].far, part == 1u);
        var bits = some[part];
        var next = 32u;         // past these there are seldom any
        while (bits != 0u || next < count) {
            var k = next;
            if (bits != 0u) { k = firstTrailingBit(bits); bits &= bits - 1u; } else { next++; }
            if (part == 1u) { k = ROOM_ - 1u - k; }
            let class_ = lists[list].stones[k].size;
            if (class_ + SWALLOWED > drawn) { continue; }
            let off = q - lists[list].stones[k].at;
            let bound = lists[list].stones[k].bound;
            if (dot(off, off) > bound * bound * 1.5) { continue; }
            let d = stone_at(lists[list].stones[k], q);
            // Finer waves have moved its surface a little, inwards and outwards. Further out is the ground at its foot.
            let off_by = d.w / bound;
            let w = (1.0 - smoothstep(0.02, 0.05, off_by)) * (1.0 - smoothstep(0.05, 0.10, -off_by)) * smoothstep(0.35, 0.65, dot(n, d.xyz));
            if (w <= 0.0) { continue; }
            if (class_ > size.x || (class_ == size.x && w > weight.x)) {
                over = vec2i(i32(k), over.x); weight = vec2f(w, weight.x); size = vec2u(class_, size.x);
            } else if (class_ > size.y || (class_ == size.y && w > weight.y)) {
                over.y = i32(k); weight.y = w; size.y = class_;
            }
        }
    }
    if (over.y >= 0) { r = paint(r, list, over.y, weight.y, ground); }
    if (over.x >= 0) { r = paint(r, list, over.x, weight.x, ground); }
    return slim_paint(list, q, r);
}

// SLIM's own colours, where a splat lies on the lander rather than the
// ground: gold foil, the dark blue panel, bare metal. Asked by place, so
// the exact view and the splats agree. q is in cells of the brick.
fn slim_paint(list: u32, q: vec3f, under: Skin) -> Skin {
    let job = lists[list].job;
    if (job.level < 17u) { return under; }
    let steps = f32(1 << (ROOT_BITS - 4u - job.level));
    let at = corner_of(job.at, job.level) - SLIM_AT + vec3i(q * steps);
    if (dot(vec3f(at), vec3f(at)) * STEP * STEP > 64.0) { return under; }
    var shape = slim_at(at + SLIM_AT);
    if (job.level >= 22u) {
        let rover = soraq_at(at + SLIM_AT);
        if (rover.x < shape.x) { shape = rover; }
    }
    let w = 1.0 - smoothstep(0.02, 0.30, shape.x / cell_size(job.level));
    if (w <= 0.0) { return under; }
    var colour = vec3f(0.55, 0.34, 0.10);       // gold foil, linear
    var rough = 0.45;
    if (shape.y == 1.0) { colour = vec3f(0.015, 0.030, 0.090); rough = 0.25; }
    if (shape.y == 2.0) { colour = vec3f(0.32, 0.33, 0.34); rough = 0.40; }
    if (shape.y == 3.0) { colour = vec3f(0.42, 0.43, 0.44); rough = 0.55; }
    if (shape.y == 4.0) { colour = vec3f(0.045, 0.045, 0.050); rough = 0.60; }
    return Skin(mix(under.colour, colour, w), mix(under.rough, rough, w));
}

fn paint(under: Skin, list: u32, which: i32, weight: f32, ground: Lie) -> Skin {
    let tint = lists[list].stones[which].tint;
    // Mostly the local ground's tone, a little of the stone's own, so rocks
    // in a mare are darker than rocks in the highlands, as they are on the
    // Moon, and read by shape and shadow rather than as dark pebbles.
    let own = mix(ground.colour * 1.05, stone_tint(tint), 0.3) * (1.0 + STONE_GRAIN * ground.grain);
    return Skin(mix(under.colour, own, weight), mix(under.rough, 0.94, weight));
}
