# Video Edit Spec — Hero Image, Speed, and the Music Bed

Covers the three edit notes: **use the image**, **speed it up**, **album music underneath, very low.**

---

## SETTLED: THE HERO IS A VIDEO

The still becomes a moving clip through **Seedance 2.5**. Prompts and exact model settings are in
`07-seedance-prompts.md` — four plates: the open, the end card, a cutaway, and the hold.

So there are two speed conversations, not one:

- **The Seedance plates** carry their own motion (slow camera push). They do **not** get a speed
  pass — ramping generated footage makes the micro-motion stutter. Set their pace in the prompt.
- **The talking-head footage** gets the speed pass below — a light global ramp plus tightened breaths.

`assets/pinky-hero-9x16.jpg` stays in the repo as the identity reference Seedance generates from,
and as the fallback frame if a plate comes back with face drift.

---

## 1. THE HERO PLATES

**Identity source:** `assets/pinky-hero-9x16.jpg` — 864 × 1536, exactly 9:16. Pink on pink, on brand.
**Generated from it:** four Seedance 2.5 plates at 1080 × 1920 — see `07-seedance-prompts.md`.

The table below applies when you are using the **still** directly (fallback, or a fast social cut).
When you are using a Seedance plate, skip the upscale and the move — the plate already has both.

| Setting | Value | Why |
|---|---|---|
| Upscale to | 1080 × 1920 | 1.25× only. Safe on a still with slow motion; do not go past 1.5×. |
| Move | Push in 100% → 107% | Ease in and out. Never linear — linear reads as a slideshow. |
| Duration per use | 4–6 sec | Under 3 sec the push looks like a glitch. Over 8 sec it looks stalled. |
| Anchor | Her eyes, upper third | Push toward the eyes, not the center of frame. |
| Blur pass (cutaways only) | Gaussian 8–12 px on the background pink | Only where text sits on top. Never on the open. |

**Where it goes:**

- **0:00–0:04** cold open — push begins *before* the first word, already moving when she speaks.
- **End card, 3 sec** — push held, CTA text over the flat pink on the right side.
- **Any short-form clip that needs a breath** — one still cutaway per clip, maximum.

**Do not:** put text over her face, crop tighter than the shoulders, or flip the image
horizontally (the highlight pattern in the hair reads wrong reversed).

---

## 2. THE SPEED PASS

> **Rule:** speed up the talking, never the silence. Her pauses are written into the script —
> they are the joke timing and the tension. A global ramp that eats the pauses kills the whole show.

**Keynote (7:00 master):**

| Pass | Setting |
|---|---|
| Global speed | **1.05×**, pitch correction **ON** |
| Effect on runtime | 7:00 → about 6:40, invisible to the audience |
| Then restore | Re-extend the `[07]` write-down hold back to a full 15 sec, and the four hit-line pauses |
| Do not exceed | 1.08×. Past that her drawl starts to click and the country goes out of it. |

**Short-form clips:**

| Pass | Setting |
|---|---|
| Global speed | **1.10×**, pitch correction **ON** |
| Breath cuts | Remove every gap over 0.4 sec that is *not* a scripted beat |
| Scripted beats to protect | after "I demoted myself" · after "he drove them to an ATM" · after "I heard that silence" · before "and nothing broke" |
| Frame rate | Shoot 30, edit 30. If you shot 60, drop to 30 on export — do not leave it 60, the speed ramp will look uncanny. |

---

## 3. THE MUSIC BED — "VERY LOW"

Your own album track. One track, one bed, no cuts between songs.

### Pick the track

- Instrumental, or vocals so low they read as texture. **No intelligible lyrics under a talking script** —
  the ear cannot process two sets of words and it will drop yours.
- No sudden drops or builds. Steady is the job.
- Long enough to run 7:00 without an obvious loop point, or loop on a bar line and crossfade 2 sec.

**Album folder (your Mac):**
`/Users/pinkytheimac/Desktop/00_CLAUDE_CODE_DESKTOP/audio/AUDIO_Music Album Suno Pro`

`[INSERT — which track from that folder]`

Copy the chosen track into `assets/` in this repo so the project travels with its own bed and the
edit is reproducible six months from now. One track. Not the folder.

> **Suno-generated album:** you own the master and there is nothing to clear, but Content ID
> fingerprints it the same as any other release — see the flagging note at the end of this section.
> If the track has vocals, pick the instrumental stem. Vocals under a talking script cost you words.

### Set the level

| Track | Target | CapCut slider | Premiere / Resolve |
|---|---|---|---|
| Voice | −16 LUFS integrated, true peak −1.5 dBTP | 100% | 0 dB, limiter at −1.5 |
| Music bed | −32 LUFS integrated | **6–10%** | clip gain **−24 dB** |
| Music under speech | 6 dB below the above | ducked | sidechain compressor, 6 dB, 200 ms release |

**The two-part ear test — trust this over any number:**

1. If you can name the song while she is talking, **it is too loud.**
2. Mute the music track. If you cannot tell anything changed, **it is too quiet.**

You want the room to feel warmer and not know why.

### Cue map (timings from `03-run-sheet.md`)

| Time | Cue | Move |
|---|---|---|
| 0:00 | Music in | Fade up over 1.5 sec, under the first word |
| ~0:22 | "I DEMOTED MYSELF" | **Cut the music out.** 1.5 sec of nothing. Fade back. |
| ~1:15 | "A JOB WITH EXCELLENT BRANDING" | Duck an extra 4 dB, recover on "you cannot sell it" |
| ~4:03–4:18 | The 15-second write-down hold | **Lift +3 dB.** This is the one place music carries the room. Never leave silence here. |
| ~4:38 | "HE DROVE THEM TO AN ATM" | **Cut out** for the laugh. Back in under "twenty-five years of excellence." |
| ~6:00 | "AND NOTHING BROKE" | **Cut out.** Stay out for 2 sec. |
| ~6:32 | CTA begins | Back in, and this is the only place it climbs — up 3 dB |
| End | Final line | Music **out** under "human intelligence first," back up on the end card |

Four hard drop-outs across seven minutes. That is the whole trick — the silence is doing the work,
the music just makes the silence expensive.

### One thing nobody warns you about

It is your album, so nobody is coming for your money. But if that album is distributed through
a DSP, **Content ID will still flag your own track** and can hold the video's monetization or
mute it outright. Before you post: claim the release in the platform's rights tool
(`[INSERT — distributor: DistroKid / CD Baby / TuneCore / other]`) and whitelist your own channels.
Do that once and it stops happening. Do it *before* the keynote clip goes up, not after.

---

## 4. CAPTIONS

Burned in, always. Roughly 85% of the feed watches this on mute first.

| Setting | Value |
|---|---|
| Style | 2–4 words per card, center, bold sans |
| Color | White with a hard shadow. **Not** pink on pink — it disappears into her background. |
| Accent color | Hot pink (pull it from the image) on the hit words only: *DEMOTED · BRANDING · ATM · BLEED · FEED · NEED · BROKE* |
| Position | Lower third, above the platform UI — keep out of the bottom 320 px on 1920 |
| Safe zone | 120 px top, 320 px bottom, 60 px sides |
| Punctuation | Keep it. Her periods are pacing. `I. DEMOTED. MYSELF.` |

**Caption the pauses too.** During the 15-second hold, hold a card on screen: `WRITE. DON'T JUDGE THE LIST.`
Fifteen seconds of a silent face with no text on a phone reads as a broken video and they swipe.

---

## 5. EXPORT

| Cut | Size | Codec | Bitrate | Loudness |
|---|---|---|---|---|
| Keynote master | 1920 × 1080 | H.264 High | 20 Mbps | −14 LUFS |
| Keynote vertical | 1080 × 1920 | H.264 High | 15 Mbps | −14 LUFS |
| Short-form ×6 | 1080 × 1920 | H.264 High | 12 Mbps | −16 LUFS |
| Audio (all) | 48 kHz | AAC 256 kbps | | true peak −1.5 dBTP |

Export the keynote master **before** the speed pass as well, and keep it. That is your archive
and your transcript source. Speed passes are not reversible once you flatten.

---

## 6. ASSET CHECKLIST

- [x] `assets/pinky-hero-9x16.jpg` — identity still, 864 × 1536
- [ ] Seedance plates A / B / C / D — `07-seedance-prompts.md`, 1080 × 1920, audio off
- [ ] `assets/` — one album track copied in from the Suno Pro folder (instrumental bed)
- [ ] Keynote footage — talking head, 30 fps
- [ ] QR code PNG, or the keyword card, per `05-cta-kit.md`
- [ ] Bumper car footage with your grandson — **optional, and it will outperform everything else here**
