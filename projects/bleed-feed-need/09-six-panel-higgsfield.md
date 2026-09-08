# SIX OFFICES — The Higgsfield Build (no HeyGen needed)

Same script as `08-six-panel-heygen.md`. Different engine, and honestly a better one for this
particular piece.

---

## FIRST — THE LAYERING QUESTION

> *"Do one image, save it, go back, add another video on top, save it, go back."*

**Don't.** Not because it is slow, though it is. Because of what it does to your face.

Every time you feed a generated frame back into a generator, it re-imagines **the entire frame** —
not just the part you are trying to change. Fix panel 2 and panel 1 quietly drifts. Fix panel 3 and
panels 1 and 2 drift again. By the sixth pass you are looking at a woman who is *related* to you.
This is not compression loss you can shrug at. It is content loss, and it compounds.

**The shape that works:**

```
6 stills  →  12 independent generations  →  ONE composite  →  ONE render
             (each locked to its own still,   (in CapCut or Premiere,
              never to another generation)     where nothing regenerates)
```

Each panel is generated **in isolation**, from its own photograph, and never sees the others.
Then they get stacked as six video tracks on one timeline. The layering you were describing is
right — it just belongs in the editor, not in the generator.

---

## WHY THIS BEATS HEYGEN HERE

Not a consolation prize. Three real reasons:

**1. Lip sync is invisible at this size.** Run the numbers. Your canvas is 1920 wide. Each panel
is about 445 px. Your mouth inside that panel is roughly **12 pixels**. Nobody on earth can see
sync at 12 pixels. You would be paying HeyGen for precision that physically cannot reach the
screen.

**2. It is your actual voice.** No clone, no uncanny vowel, no six-panels-six-voices problem.
You record the script once, straight through, the way you would deliver it.

**3. Seedance holds a face better on short clips.** An 8-second generated idle beats a 7-second
photo avatar for identity, every time. Avatar IV starts drifting the moment it has to make a mouth
do something specific.

**What you give up:** the mouths will not match the words. At 12 pixels, on a video wall, reading
as a bank of monitors — that is not a flaw anybody registers. It reads as a grid of live feeds,
which is precisely what it is supposed to be.

---

## THE COSTS, CHECKED

| | |
|---|---|
| One 8-second clip, 1080p, 16:9 | **52 credits** |
| 12 clips (6 panels × 2 acts) | **624 credits** |
| 6 clips (Act 1 only, reuse with a grade for Act 4) | **312 credits** |
| Your balance | **5,380 credits**, Creator plan |

Comfortable either way. Generate the full twelve.

---

## THE BUILD

### Step 1 — Six stills

One full-frame image per office. **Not crops from the grid** — separate renders, each its own
frame. Same rooms, same wardrobe, same woman. This is the one input that decides whether the whole
thing looks expensive or cheap.

### Step 2 — The voiceover

The whole script from `08-six-panel-heygen.md`, straight through, 1:38, with the written pauses
left in.

**Generated, in your own cloned voice** — ElevenLabs, `Casandra's Cloned Voice`:

| | |
|---|---|
| `voice_id` | `bCtP6GbhJ4ZBye4WStg1` |
| `model_id` | `eleven_v3` — the only one that honors inline direction tags |
| Cost | ~1,237 credits (~27¢) per take |
| Flow | https://elevenlabs.io/app/flows/xFJucNmEZYQ1XZRWEuhE |

`eleven_v3` is the reason this works. It reads bracketed tags as **direction**, not as words, so
the delivery marks in the script translate straight across:

| Script direction | v3 tag |
|---|---|
| `[ ... FLAT. DRY ... ]` | `[flat]` `[deadpan]` `[dry]` |
| `[ ... TIRED ... ]` | `[tired]` `[exhausted]` `[weary]` `[sighs]` |
| `[ ... LIFT ... ]` | `[emphatic]` `[lifting]` `[strong]` |
| `[ ... VERY QUIET ... ]` | `[quietly]` `[softly]` |
| `[ ... PAUSE ... ]` / `//` | ` ... ` — ellipses beat any tag for timing |

**Two things to get right in the text you send it:**

1. Write **`A.I.`**, not `AI`. Unpunctuated, it gets read as a word — "aye" — and the last line of
   your video is the one place you cannot afford that.
2. Keep the ellipses. They are doing the pause work, and they are more reliable than any tag.

**Or record it yourself.** Twenty minutes and a quiet room still beats a clone, and this script is
built on your timing. The generated take is there so you are not blocked, and it is good enough to
ship. Either way, lay the audio down **before** you generate video — the voice sets the real
timing, and you want the clips cut to the voice rather than the voice squeezed into the clips.

### Step 3 — Generate twelve clips

**Settings, identical for all twelve:**

| Param | Value |
|---|---|
| `model` | `seedance_2_5` |
| `mode` | `omni_reference` |
| `medias[].role` | `start_image` — that panel's still |
| `aspect_ratio` | `16:9` (these are landscape boxes, not vertical) |
| `resolution` | `1080p` |
| `duration` | `8` |
| **`generate_audio`** | **`false`** — always. Your VO is the audio. |
| `bitrate_mode` | `high` |

**The prompt formula.** Same skeleton every time, one line swapped:

```
A woman with long honey-highlighted hair in a soft pink blazer sits at her desk in a warm
pink-and-gold office at dusk, city lights behind her. [MOTION LINE]. Camera almost locked
off with the faintest slow drift. Cinematic warm lighting, shallow depth of field,
photographic. No talking, no walking, no hand gestures entering frame, no background change.
```

**The motion lines:**

| Panel | Act 1 — the roll call | Act 4 — agent-powered |
|---|---|---|
| **CEO** | Hands clasped, composed, one slow blink, faintly pleased with herself | Leaning back, calm, a small knowing smile settling in |
| **MARKETING** | Pen resting at her lips, thinking, eyes moving slightly | Pen down, notebook closed, relaxed and still |
| **SALES** | Phone to her ear, listening, a small patient sigh | Phone down on the desk, shoulders dropped, at ease |
| **ADMIN** | Head propped on one hand, writing slowly, tired around the eyes | Hand away from her face, sitting up, unhurried |
| **CONTENT** | Rubbing her temple at the laptop, exhausted, a slight wince | Laptop closed, leaning back, quietly amused |
| **OPERATIONS** | Scrolling a tablet, brow drawn, weary | Tablet set down, arms relaxed, watching something work |

### Step 4 — Loop each clip to fill the runtime

Every panel is on screen for the whole 1:38, not just its own line. Seedance gives you 8 seconds.

**Ping-pong the loop:** place the clip, duplicate it, reverse the copy, butt them together.
8 sec becomes a seamless 16, and 16 tiles cleanly to cover the act. Because none of the motion is
directional — breathing, blinking, a drift — the turnaround is invisible. Do **not** hard-cut a
loop; that flicker is the one thing an audience does notice.

### Step 5 — Composite once

Six video tracks, your grid image locked underneath as the alignment reference, panel coordinates
and the speaking/waiting/dark states all in **`08-six-panel-heygen.md`** — that part of the spec is
engine-agnostic and does not change.

Audio: your VO on one track, album bed underneath per `06-video-edit-spec.md`. **No panel carries
audio.** The panels are pictures; the voice sits above all of them.

### Step 6 — Captions

Burned in, per `06`. These matter more here than in a normal talking-head, because captions are
what tell the eye which panel is speaking. Accent the hit words in hot pink:
*RELIEVED · HUMAN-LED · AGENT-POWERED · FIRST · LAST.*

---

## THE ONE PLACE TO SPEND EXTRA

Act 4 lives or dies on the bottom row looking **genuinely relieved** — ADMIN, CONTENT, OPERATIONS.
That is the argument made visible. If a generation comes back and she still looks tired in those
three boxes, regenerate. Do not fix it with a grade and hope. The whole video is one sentence:
*same woman, same rooms, completely different life.* The bottom row is where that sentence lands.

---

## WHAT I NEED FROM YOU TO RUN THIS

1. The six stills — full-frame, one per office
2. Confirmation to spend the credits (624 for all twelve)

Then I generate all twelve here, wait on them together, and hand you the finished clips ready to
drop on the timeline.
