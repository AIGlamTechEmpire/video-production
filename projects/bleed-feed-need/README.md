# BLEED. FEED. NEED.

A 7-minute keynote and its whole video kit.

**The argument:** a business that depends entirely on its owner is not a business, it is a job with
excellent branding. **The exercise:** the room writes a list, circles one line, and puts a date on it.
**The ask:** bring me the paper.

---

## Files, in the order you need them

| # | File | What it is for |
|---|---|---|
| 01 | [`01-keynote-7min-master.md`](01-keynote-7min-master.md) | The directed script — beats, tone marks, hit lines, optional trims. **The only file you edit.** |
| 02 | [`02-teleprompter-clean.txt`](02-teleprompter-clean.txt) | Spoken words only, every bracket stripped. This is what goes on the prompter. *Generated.* |
| 03 | [`03-run-sheet.md`](03-run-sheet.md) | Every section timed, with a cumulative clock. *Generated.* |
| 04 | [`04-shortform-cutdowns.md`](04-shortform-cutdowns.md) | Six vertical clips pulled from the keynote, plus a three-week posting order. |
| 05 | [`05-cta-kit.md`](05-cta-kit.md) | Three CTA mechanics — QR, keyword, booked session. Pick one, use it everywhere. |
| 06 | [`06-video-edit-spec.md`](06-video-edit-spec.md) | Speed pass, music bed levels and cue map, captions, export presets. |
| 07 | [`07-seedance-prompts.md`](07-seedance-prompts.md) | Seedance 2.5 prompts and settings for the four hero plates. |
| 08 | [`08-six-panel-heygen.md`](08-six-panel-heygen.md) | The six-office panel video — script, HeyGen render list, composite spec. |
| 09 | [`09-six-panel-higgsfield.md`](09-six-panel-higgsfield.md) | The same panel video built on Higgsfield/Seedance with your own voiceover — no HeyGen. |
| 10 | [`10-image-prompts-chatgpt.md`](10-image-prompts-chatgpt.md) | Paste-ready prompt to generate the twelve source images, plus the image-to-line index. |

## Regenerate 02 and 03 after any edit to 01

```bash
python3 scripts/build_scripts.py projects/bleed-feed-need
```

---

## Current state

**Runtime:** 6:52 built, landing at 7:00 once the CTA mechanic is pasted into `[12]`.
**Word count:** 817 spoken.

### Two videos in this project

| Piece | Built from | Runtime |
|---|---|---|
| **The keynote** — files 01–07 | You on camera, Seedance plates for the open and end card | 7:00 |
| **Six Offices** — file 08 | HeyGen photo avatars, one per panel of the grid | 1:38 / 0:58 cut |

They share a voice, a music bed, and a closing line, so they work as one campaign.

### Still needs Pinky

Everything below is marked `[INSERT — …]` in the files. Nothing was guessed.

- [ ] **The CTA mechanic** — pick A, B, or C in `05-cta-kit.md`, then paste the spoken line into `[12]` of the master
- [ ] **The destination** — URL, or keyword and number, or booking link
- [ ] **What they get back** — one sentence, and how fast it arrives
- [ ] **The album track** — which one from the Suno Pro folder, copied into `assets/`
- [ ] **The distributor** — for whitelisting your own music against Content ID
- [ ] **Six full-res panel stills** — the originals behind the grid, or crops for me to upscale
- [ ] **HeyGen Creator plan** — the free tier caps at 720p and burns a watermark

### Do not cut

The 15-second write-down silence `[07]`, the ATM story `[08]`, the "what did you do yesterday"
question `[09]`, and the CTA `[12]`. Everything else has a trim order at the bottom of the master.
