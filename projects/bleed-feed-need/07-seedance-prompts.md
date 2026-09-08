# Seedance 2.5 — Prompt Pack for the Hero Video

The hero still becomes a moving clip. Source: `assets/pinky-hero-9x16.jpg` (864 × 1536, 9:16).

**Model:** `seedance_2_5` (Bytedance) — 4 to 30 sec, up to 1080p, native 9:16.

---

## THE SETTINGS THAT MATTER MORE THAN THE PROMPT

| Param | Value | Why |
|---|---|---|
| `mode` | `omni_reference` | Required to hold her identity from the still. `t2v` ignores the photo. |
| `medias[].role` | `start_image` | The photo is frame one, not a style hint. |
| `aspect_ratio` | `9:16` | Matches the source exactly — no crop, no re-frame drift. |
| `resolution` | `1080p` | Gives you 1080 × 1920 with no upscale step. |
| **`generate_audio`** | **`false`** | **Non-negotiable.** Default is `true`. Leave it on and Seedance invents room tone and breath that fights your album bed and your voiceover. |
| `duration` | `5` for cutaways, `8` for the open | Longer is not better — face drift compounds after about 8 seconds. |
| `bitrate_mode` | `high` | You are grading and adding captions on top. Give yourself the headroom. |

---

## THE RULE FOR EVERY PROMPT BELOW

Seedance holds a face when you ask for **small motion and a moving camera.** It loses a face when
you ask for big motion. So: the camera does the work, she barely moves.

**Never ask for:** turning around, walking, standing up, changing expression dramatically,
speaking full sentences, hands entering frame, or a background change. Every one of those is a
face-drift generator.

---

## PROMPT A — THE OPEN (8 sec)
*Runs under the cold open, before and through "I demoted myself."*

```
A confident woman with long honey-highlighted wavy dark hair and a pink ribbed tank top stands
against a flat hot pink seamless backdrop. She holds the camera's gaze, breathing naturally, with
one slow blink and the faintest lift at the corner of her mouth. Her hair moves slightly, as if a
studio fan is barely on. Camera pushes in very slowly toward her eyes. Soft even beauty lighting,
no shadows on the background, shallow depth of field. Photographic, editorial, still and composed.
```

**Negative direction to include if the field is available:** `no talking, no walking, no hand
gestures, no background change, no zoom out, no cuts`

**Params:** `duration: 8` · `resolution: 1080p` · `aspect_ratio: 9:16` · `generate_audio: false` · `mode: omni_reference`

---

## PROMPT B — THE END CARD (5 sec)
*Runs under the CTA. Leave the right third of frame clean for text.*

```
The same woman against the flat hot pink backdrop, framed slightly left of center with open pink
space on the right side of the frame. She is still, calm, a small warm closed-mouth smile settling
in. Camera holds almost locked with the slightest drift to the right. Soft even beauty lighting,
flat pink seamless background, editorial portrait.
```

**Params:** `duration: 5` · `resolution: 1080p` · `aspect_ratio: 9:16` · `generate_audio: false` · `mode: omni_reference`

> The drift to the right opens the negative space as the CTA text fades in. Put the QR or the
> keyword card in that pink, never over her.

---

## PROMPT C — SHORT-FORM CUTAWAY (4 sec, loopable)
*One per clip, maximum. Use it on a beat, not on a punchline.*

```
The same woman against the flat hot pink backdrop, perfectly still, one slow blink, hair barely
settling. Camera locked off. Soft even lighting, flat pink seamless background.
```

**Params:** `duration: 4` · `resolution: 1080p` · `aspect_ratio: 9:16` · `generate_audio: false` · `mode: omni_reference`

Loop it by reversing the second half in the edit — a 4-second clip becomes 8 with no visible seam,
because nothing in frame moves directionally.

---

## PROMPT D — THE HOLD PLATE (6 sec, for the 15-second write-down)
*Stretched or looped under `[07]` while the room writes. Music lifts +3 dB here.*

```
The same woman against the flat hot pink backdrop, arms relaxed, waiting patiently with a
knowing, amused expression, one eyebrow just barely raised. She is not talking. Camera very
slowly pushes in. Soft even lighting, flat pink seamless background.
```

**Params:** `duration: 6` · `resolution: 1080p` · `aspect_ratio: 9:16` · `generate_audio: false` · `mode: omni_reference`

> The raised eyebrow is doing comedy work. She is waiting on the room and the room knows it.
> Put the caption card `WRITE. DON'T JUDGE THE LIST.` over the lower third.

---

## RUN ORDER

1. Generate **A** first, at `duration: 5` as a cheap test. Check her face at the last frame.
2. Face held → re-run A at `duration: 8`. Face drifted → cut the prompt down to camera move plus
   one micro-motion and try again. Do not add words to fix drift; remove them.
3. Then B, C, D.
4. Pull all four into the edit before you touch the speed pass or the music.

**Do not** run the four as one long generation and cut it up. Four separate 4-to-8 second clips
hold identity far better than one 30-second clip, and 30 seconds costs you the same as the four
combined without the safety.

---

## WHAT SEEDANCE IS NOT DOING HERE

It is not making her talk. The keynote audio is **your voice, recorded** — the script in
`02-teleprompter-clean.txt`. Seedance is producing the plates the voice sits on: the open, the
end card, the cutaways, the hold. If you also want a lip-synced avatar version, that is a
different tool and a different build. Say so and it gets its own file.
