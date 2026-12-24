/**
 * WHY: feet, and wings that do not hit the ground, above, beside or over the head. The ground exists only on
 * the card, so the card is asked: 25 rays down under the eye, for a walker to stand on, and at 39 points along
 * the way how far the nearest rock is and which way is out. The answer is a few frames old, but rock does not
 * move: near a point that was asked, its distance still says how far the rock is from where the eye is now.
 *
 * Nothing here takes the ground to be below. An eye that did was thrown on top of every arch it flew under.
 */
import type { Camera, Vec3 } from '../camera.ts';
import type { Feet, Renderer } from '../gpu/frame.ts';
import { RADIUS } from './ground.ts';

const EYE = 1.7;
const KNEELING = 0.35;  // with C held, to look at a pebble
const LEAST = 0.25;     // a flier's eye stays this far from all ground
const SIDE = 5;         // these four as in feet.wgsl
const STEP = 0.25;      // metres between the rays down
const ALONG = 39;
const SECONDS = 0.8;
const BRAKE = 0.3;      // seconds: an approach is never faster than would reach the rock in this time
const STEEP = 0.45;     // ground that leans more than this (cosine) is a wall to a walker
const TOP = RADIUS + 16000;     // metres from the middle of the world: no ground is higher
const BELIEVE = 8;      // metres inside rock: deeper than this is not rock round the eye, it is a coarse field in error

const dot = (a: Vec3, b: Vec3): number => a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
const cross = (a: Vec3, b: Vec3): Vec3 => [a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]];
const along = (a: Vec3, s: number, b: Vec3, t: number): Vec3 => [a[0] * s + b[0] * t, a[1] * s + b[1] * t, a[2] * s + b[2] * t];

/**
 * Where a turning head will look a quarter of a second from now, so that ground about to come into view is made
 * first. `swing` is how fast the gaze moves, per second. The check that turns right round asks the same.
 */
export function lookingSoon(ahead: Vec3, swing: Vec3): Vec3 {
    const turned = [0, 1, 2].map((k) => ahead[k]! + Math.max(-4, Math.min(4, swing[k]!)) * 0.25) as Vec3;
    return along(turned, 1 / (Math.hypot(...turned) || 1), turned, 0);
}
const minus = (a: Vec3, b: Vec3): Vec3 => [a[0] - b[0], a[1] - b[1], a[2] - b[2]];

/** The eye's height from the middle of the world, and its motion, split into rising and level. */
interface Travel { r: number; up: Vec3; rise: number; level: number; course: Vec3 }
function travel(camera: Camera): Travel {
    const { eye, motion } = camera;
    const r = Math.hypot(...eye) || 1;
    const up = along(eye, 1 / r, eye, 0);
    const rise = dot(motion, up);
    const flat = along(motion, 1, up, -rise);
    const level = Math.hypot(...flat);
    return { r, up, rise, level, course: level > 1e-6 ? along(flat, 1 / level, flat, 0) : [0, 0, 0] };
}
/** Where the eye gets in so many seconds: round the world, not straight on. */
function onward({ r, up, rise, course }: Travel, arc: number, seconds: number, to: Vec3 = [0, 0, 0]): Vec3 {
    const away = r + rise * seconds;
    const high = Math.cos(arc * seconds) * away, on = Math.sin(arc * seconds) * away;
    for (let k = 0; k < 3; k++) to[k] = up[k]! * high + course[k]! * on;
    return to;
}

/** A point that was asked: how far the nearest rock is, below zero inside it, and the way out. */
interface Probe { readonly at: Vec3; readonly out: Vec3; far: number }

/** Makes a motion go outwards at least so fast. */
function press(v: Vec3, out: Vec3, need: number): void {
    const short = need - dot(v, out);
    if (short > 0) for (let k = 0; k < 3; k++) v[k]! += out[k]! * short;
}

/** At speed the eye keeps further from the ground than at rest. */
const floorAt = (speed: number): number => LEAST + Math.min(12, Math.max(0, speed - 30) * 0.02);

export class Walker {
    /** Metres from the eye straight down to the ground, as far as known. */
    clearance = Infinity;
    /** Metres to the nearest ground on any side. */
    nearest = Infinity;
    private from: Feet | null = null;
    private heights: Float32Array | null = null;
    /** Written over by every answer: one comes in each frame, and is gone through several times. So plain numbers there, too. */
    private readonly probes: Probe[] = Array.from({ length: ALONG }, () => ({ at: [0, 0, 0], out: [0, 0, 0], far: 0 }));
    private answered = false;
    /** Where the last question was asked, and whether a leap since has made answers in flight stale. */
    private askedAt: Vec3 | null = null;
    private deaf = false;
    /** Metres above the land at large, and how high that lies. */
    private high = 0;
    private land = NaN;
    private known = false;
    private rested = 0;
    /** Not trusting the probes yet after a leap to a chosen viewpoint: see `hold`. */
    private held = false;
    /** For the panel, while SLIM's black picture is chased: is the eye pinned, what does the nearest
     *  probe claim raw (before BELIEVE disbelieves it), how far has the eye drifted from the viewpoint
     *  it was pinned to, and what wish ended the hold. A screenshot of these four says whether the eye
     *  moved, the ground rose, or neither. */
    holding = false;
    probeFar = NaN;
    drift = NaN;
    released = NaN;
    /** The viewpoint `hold` was given, kept after the hold ends as a height the push may not go below near it. */
    private anchor: Vec3 | null = null;

    /** All of it, once a frame, after the camera has moved. Tells the renderer where the eye goes next. */
    step(camera: Camera, renderer: Renderer, seconds: number): void {
        this.stand(camera, seconds);
        const t = travel(camera);
        renderer.feet = this.ask(camera, t);
        this.hurry(camera, t, seconds);
        const high = Number.isFinite(this.nearest) ? this.nearest : t.r - TOP;
        renderer.deep = Math.max(0.1, Number.isFinite(this.nearest) ? this.nearest : 100);
        renderer.speed = [...camera.motion];
        const { swing } = camera;
        const busy = Math.hypot(...camera.motion) > 0.02 * Math.min(1, Math.max(0.1, high)) || Math.hypot(...swing) > 0.01;
        this.rested = busy ? 0 : this.rested + seconds;
        renderer.moving = this.rested < 0.25;
        renderer.soon = { eye: this.soon(t, 0.35), ahead: lookingSoon(camera.view().ahead, swing) };
    }

    /**
     * High up the keys cover more ground. That must not be felt: a speed that followed the ground below, or the
     * nearest rock, went in and out like an accordion over every ridge. So it goes by the height over the land at
     * large, a mean over some seconds of flight, and even that only slowly. Up to a few hundred metres the wheel
     * alone says how fast.
     */
    private hurry(camera: Camera, { r }: Travel, seconds: number): void {
        if (Number.isFinite(this.clearance)) {
            const ground = r - this.clearance;
            this.land = Number.isNaN(this.land) ? ground : this.land + (ground - this.land) * (1 - Math.exp(-seconds / 4));
            // In a fall from orbit the land changes faster than any mean. It may not be off by more than the half.
            const least = 0.6 * this.clearance, most = 1.6 * this.clearance + 200;
            this.land = r - Math.min(most, Math.max(least, r - this.land));
        }
        this.high = Math.max(0, Number.isNaN(this.land) ? r - TOP : r - this.land);
        const pace = camera.walking ? 1 : 1 + this.high ** 2 / (this.high + 20000) / 40;
        camera.pace = this.known || camera.pace > pace * 50 ? camera.pace * (pace / camera.pace) ** (1 - Math.exp(-seconds / 0.4)) : pace;
    }

    /** The card's answer to what `ask` asked: heights of the ground from where the rays started, and the probes. */
    hear(from: Feet, heights: Float32Array, probes: Float32Array): void {
        // An answer asked before a leap is about the old place, and it can arrive after the leap:
        // believed at the start, an answer from orbit once set the eye down by a ground height
        // measured thousands of kilometres away, underground, where every later ray starts in
        // rock and knows nothing, so nothing lifted it out. Answers are a few frames old, so one
        // asked kilometres from the latest question is from before the leap and says nothing here.
        if (this.deaf || (this.askedAt && Math.hypot(...minus(from.at, this.askedAt)) > 5000)) return;
        this.from = from;
        this.heights = heights;
        const { way } = from;
        if (!way) return;
        const arc = Math.min(1.5, way.level / way.r);
        this.probes.forEach((p, i) => {
            onward(way, arc, SECONDS * (i / (ALONG - 1)) ** 1.5, p.at);
            for (let k = 0; k < 3; k++) p.out[k] = probes[i * 4 + k]!;
            p.far = probes[i * 4 + 3]!;
        });
        this.answered = true;
    }

    forget(): void {
        this.held = false;
        this.holding = false;
        this.probeFar = this.drift = this.released = NaN;
        this.anchor = null;
        this.known = false;
        this.heights = null;
        this.answered = false;
        this.deaf = true;
        this.clearance = this.nearest = Infinity;
        this.land = NaN;
    }

    /**
     * After a leap to a viewpoint chosen in advance, the first probes answer from coarse bricks, whose
     * smoothed surface can lie a hundred metres from the drawn ground on a crater slope: at SLIM's site
     * they put the eye 114 m inside rock that was not there, and `stand` threw it that far up in a frame.
     * A timed reprieve was not enough: when it ran out the probes still disagreed, and the rate-limited
     * push, out along the coarse field's slope, walked the eye into the drawn ground and the picture went
     * black. Nor was ending the hold when the probes sounded plausible: a coarse answer can sound
     * plausible for a frame, open air at the eye and ground below it, and the next answer puts the eye
     * a few metres inside rock again, inside the BELIEVE bound, and the push resumes along the coarse
     * slope until the eye clips through the drawn ground. That is the third visit on video: ground for
     * a few seconds, then black.
     *
     * So the probes do not end the hold at all. The eye is pinned to the viewpoint it was given, which
     * was chosen to be in open air, and only the visitor ends it, by asking to move: `guide` sees the
     * wish and lets go. Looking round, the wheel and the sun drag move nothing and keep the hold. The
     * viewpoint is remembered after that, too: near it, the push out of rock may not take the eye below
     * the height it was put at, since that height is known open air and the field there is the thing in
     * error. A claim deeper than BELIEVE is still not believed at all (see `rock`), and while such a
     * claim stands the guide lets the eye fly level or up but not down into ground it knows nothing of.
     */
    hold(eye: Vec3): void {
        this.held = true;
        this.holding = true;
        this.released = NaN;
        this.anchor = [...eye];
    }

    private ask(camera: Camera, t: Travel): Feet {
        this.deaf = false;
        this.askedAt = [...camera.eye];
        // The rays down start a little ahead, so that a walker is still over them when the answer comes.
        return {
            at: along(camera.eye, 1, t.course, t.level < 25 ? t.level * 0.04 : 0), down: along(t.up, -1, t.up, 0),
            course: t.course, arc: Math.min(1.5, t.level / t.r), rise: t.rise, way: t,
        };
    }

    /** How far a place is from the nearest rock, and the way out; null where nothing was asked close enough. */
    private rock(place: Vec3): { far: number; out: Vec3 } | null {
        if (!this.answered) return null;
        let best = this.probes[0]!, least = Infinity;
        for (const p of this.probes) {
            const x = place[0] - p.at[0], y = place[1] - p.at[1], z = place[2] - p.at[2];
            const off = x * x + y * y + z * z;
            if (off < least) { least = off; best = p; }
        }
        // Rock near that point is as good as a plane for about as far as it is away.
        if (Math.sqrt(least) > 3 + Math.abs(best.far)) return null;
        const far = best.far + dot(best.out, minus(place, best.at));
        // Ground made finer can grow round an eye by metres, a boulder's worth, but not by tens of metres:
        // a claim that deep is a coarse field smoothing a slope away, and believing it once threw the eye
        // 114 m up, and set `soon` making fine ground 114 m from where the eye was, which kept the coarse
        // answer alive. It says nothing, so it is answered as nothing.
        if (far < -BELIEVE) return null;
        return { far, out: best.out };
    }

    /** Height of the ground below the eye, from the middle of the world; NaN where the last answer says nothing. */
    private ground(camera: Camera, { up, r }: Travel): number {
        if (this.from && this.heights) {
            const { at, down } = this.from;
            const raw = cross(down, Math.abs(down[0]) > 0.8 ? [0, 1, 0] : [1, 0, 0]);
            const side = along(raw, 1 / Math.hypot(...raw), raw, 0);
            const other = cross(down, side);
            const off = minus(camera.eye, at);
            const x = dot(off, side), y = dot(off, other);
            const reach = STEP * (SIDE - 1) / 2;
            // After a leap the next answers are still about the old place. From high up that hardly matters.
            const middle = -this.heights[12]!;
            if (Math.hypot(x, y) < reach * 1.5 + (middle < 1e8 ? Math.min(2000, Math.max(0, middle) * 0.3) : 0)) {
                const most = SIDE - 1.001;
                const u = Math.min(most, Math.max(0, x / STEP + 2)), v = Math.min(most, Math.max(0, y / STEP + 2));
                const i = Math.floor(u), j = Math.floor(v), a = u - i, b = v - j;
                // A ray that started in rock knows nothing (feet.wgsl answers 1e9) and is left out, never mixed in: a
                // twentieth part of one put the ground fifty thousand kilometres up, and a walker's eye with it. The rays
                // that do know are a quarter of a metre apart, so even one alone is near enough.
                let sum = 0, weight = 0;
                for (const [p, q, w] of [[i, j, (1 - a) * (1 - b)], [i + 1, j, a * (1 - b)], [i, j + 1, (1 - a) * b], [i + 1, j + 1, a * b]] as const) {
                    const h = this.heights[q * SIDE + p]!;
                    if (Math.abs(h) < 1e8) { sum += h * (w + 1e-3); weight += w + 1e-3; }
                }
                if (weight > 0) return Math.hypot(...at) + sum / weight;
            }
        }
        const rock = this.rock(camera.eye);
        return rock && dot(rock.out, up) > 0.35 ? r - rock.far / dot(rock.out, up) : NaN;
    }

    /**
     * Bends a wanted motion: along rock and never into it. It is turned rather than slowed, so a flight over hills
     * keeps its speed; only straight at a wall or the ground it brakes.
     */
    guide(camera: Camera, wish: Vec3): Vec3 {
        const v = [...wish] as Vec3;
        let speed = Math.hypot(...v);
        // Top speed: at the ground 600 m/s, a hundred metres up a kilometre a second.
        const most = this.answered || Math.hypot(...camera.eye) > TOP ? 600 + 5 * this.high : 50;
        if (speed > most) {
            for (let k = 0; k < 3; k++) v[k]! *= most / speed;
            speed = most;
        }
        if (speed < 1e-4) return v;
        // Asking to move ends a hold: the visitor takes the eye back from the viewpoint it was pinned to.
        if (this.held) this.released = speed;
        this.held = false;
        this.holding = false;
        const limits = this.limits(camera, v, speed, 0);
        const along_ = (): void => {
            // Where several planes meet, going round a few times finds the way along all of them.
            for (let round = 0; round < 4; round++) for (const { out, need } of limits) press(v, out, need);
        };
        along_();
        if (camera.walking) return v;
        const left = Math.hypot(...v);
        const turned = Math.min(1, Math.max(0, (left / speed - 0.35) / 0.4));
        const wanted = left + (speed - left) * turned * turned * (3 - 2 * turned);
        if (left > 1e-3 && wanted > left) {
            for (let k = 0; k < 3; k++) v[k]! *= wanted / left;
            along_();
        }
        return v;
    }

    /** The last word, for rock that would be hit within a fifth of a second. No softness here. */
    halt(camera: Camera): void {
        if (this.held) return;
        const speed = Math.hypot(...camera.motion);
        if (speed < 1e-4) return;
        for (let round = 0; round < 3; round++) {
            for (const { out, need } of this.limits(camera, camera.motion, speed, 0.2)) press(camera.motion, out, need);
        }
    }

    /** How fast the motion must at least go outwards from each rock on its way. `within`: only those so near, seconds. */
    private limits(camera: Camera, v: Vec3, speed: number, within: number): { out: Vec3; need: number }[] {
        const { eye } = camera;
        const t = travel(camera);
        const here = this.rock(eye);
        const floor = camera.walking || within > 0 ? LEAST : floorAt(speed);
        const limits: { out: Vec3; need: number }[] = [];
        const limit = (out: Vec3, need: number): void => { limits.push({ out, need: Math.min(need, speed + 5) }); };
        if (!camera.walking) {
            const far = here ? here.far : t.r > TOP ? t.r - TOP : Infinity;
            if (Number.isFinite(far)) limit(here ? here.out : t.up, (floor - far) / (within > 0 ? within * 0.5 : BRAKE));
            // No answer at the eye, below the top of the world, means a claim too deep to believe: the
            // ground there is unknown, so the eye may fly level or up, but not down into it. Believing
            // nothing must not mean falling through the drawn ground for want of a floor.
            else if (this.answered) limit(t.up, 0);
        }
        for (const p of this.answered ? this.probes : []) {
            const x = p.at[0] - eye[0], y = p.at[1] - eye[1], z = p.at[2] - eye[2];
            const seconds = (x * v[0] + y * v[1] + z * v[2]) / (speed * speed);
            if (seconds < 0.02 || (camera.walking && seconds > 0.4) || (within > 0 && seconds > within)) continue;
            // A claim deeper than BELIEVE is a coarse field in error, and what lies behind it is unknown.
            if (p.far < -BELIEVE) break;
            const against = dot(p.out, v) < 0;
            // As seen from here the rock at that point is a plane this far away.
            const plane = p.far - (p.out[0] * x + p.out[1] * y + p.out[2] * z);
            if (against && !camera.walking) limit(p.out, (floor - plane) / seconds);
            if (against && camera.walking) {
                // Only walls stop a walker, and they push sideways. Slopes are for the feet.
                const tilt = dot(p.out, t.up);
                const flat = along(p.out, 1, t.up, -tilt);
                const size = Math.hypot(...flat);
                if (tilt < STEEP && size > 0.3) limit(along(flat, 1 / size, flat, 0), (floor - plane) / seconds / size);
            }
            // What lies behind the first rock on the way is no matter. Its way out may even be the far side.
            if (p.far < 0) break;
        }
        return limits;
    }

    /** After the motion: sets a walker's eye above the ground, or pushes a flier's out of the rock. */
    private stand(camera: Camera, seconds: number): void {
        const t = travel(camera);
        if (this.answered) {
            const p = this.probes[0]!;
            this.probeFar = p.far + dot(p.out, minus(camera.eye, p.at));
        }
        this.drift = this.anchor ? Math.hypot(...minus(camera.eye, this.anchor)) : NaN;
        const here = this.rock(camera.eye);
        this.nearest = here ? here.far : t.r > TOP ? t.r - TOP : this.nearest;
        let ground = this.ground(camera, t);
        // The rays down can claim ground far above the eye, which is the same coarse error as a probe
        // deep in rock, and is believed as little: it once would have lifted a walker by the whole claim.
        if (!Number.isNaN(ground) && t.r - ground < -BELIEVE) ground = NaN;
        if (!Number.isNaN(ground)) this.clearance = t.r - ground;
        else if (t.r > TOP) this.clearance = t.r - TOP;
        // Held: the eye stays at the viewpoint it was given, whatever the probes say, until the visitor
        // asks to move and `guide` lets go. There is no gravity here and no other hand on the eye, so
        // pinning it is the whole of keeping it out of the drawn ground while the fine bricks arrive.
        if (this.held) {
            if (this.anchor) for (let k = 0; k < 3; k++) camera.eye[k] = this.anchor[k]!;
            camera.motion.fill(0);
            return;
        }
        if (camera.walking) {
            if (Number.isNaN(ground)) return;
            // Near a held viewpoint, ground claimed far below is the coarse field again: do not lower
            // the eye to stand on it. Plausible ground, a few metres down, is stood on as usual.
            if (this.anchor && this.clearance > 20 && Math.hypot(...minus(camera.eye, this.anchor)) < 60) return;
            // Smooth over small bumps when slow. When fast, never more than half a metre of way behind the ground.
            const high = (camera.held.has('KeyC') ? KNEELING : EYE) + floorAt(t.level) - LEAST;
            // The first ground known after a leap is coarse, and at the start it lies kilometres
            // from the drawn ground while bricks refine: come down towards it over a second or
            // two, following it as it grows fine, never in one frame to a height only claimed.
            let lift = (high - this.clearance) * (this.known ? 1 - Math.exp(-seconds * (12 + 2 * t.level)) : 1 - Math.exp(-seconds * 3));
            lift = Math.max(lift, LEAST - this.clearance);
            if (this.clearance < 20) this.known = true;
            for (let k = 0; k < 3; k++) camera.eye[k]! += t.up[k]! * lift;
            this.clearance += lift;
        } else if (here && here.far < LEAST) {
            // Ground that becomes finer may grow round the eye. Out the shortest way, gently if it only comes
            // close, and never in one leap: how far inside the coarse field claims the eye is can be a hundred
            // metres of smoothing error, and the fine field that would correct it is still being made.
            const push = Math.min((LEAST - here.far) * (here.far < 0 ? 1 : 0.3), 0.05 + 4 * seconds);
            for (let k = 0; k < 3; k++) camera.eye[k]! += here.out[k]! * push;
            this.nearest += push;
            // Near a held viewpoint the push may not take the eye below the height it was put at: that
            // height is known open air, and out along a coarse slope is how the eye was walked into
            // the drawn ground. Further away the field is taken at its word again, arches and all.
            if (this.anchor && Math.hypot(...minus(camera.eye, this.anchor)) < 60) {
                const r = Math.hypot(...camera.eye), high = Math.hypot(...this.anchor);
                if (r < high) for (let k = 0; k < 3; k++) camera.eye[k]! *= high / r;
            }
        }
    }

    /** Where the eye will be in `seconds`, and never in the ground. */
    private soon(t: Travel, seconds: number): Vec3 {
        const there = onward(t, Math.min(1.5, t.level / t.r), seconds);
        const rock = this.rock(there);
        const least = Math.min(1, Math.max(LEAST, this.nearest));
        if (rock) return rock.far < least ? along(there, 1, rock.out, least - rock.far) : there;
        const r = Math.hypot(...there);
        return r < TOP && t.r > TOP ? along(there, TOP / r, there, 0) : there;
    }
}
