# Six Offices — Image Prompts (paste into ChatGPT)

Twelve standalone images, one per office per act. **Not a grid.** The grid gets assembled in the
edit; the generator's only job is six clean full-frame portraits, twice.

Why twelve separate frames instead of one grid: in a 3-across grid, each panel is only ~23% of the
width, so her face lands around 90–110 px no matter how big you render the sheet. Generated as its
own frame, each face lands at 400–600 px — enough for Seedance to hold identity and enough to
scale *down* into the panel box instead of up.

---

## PASTE THIS BLOCK

```
I need 12 separate images — one office per image. Do NOT make a grid, a collage,
a contact sheet, or put more than one office in a single image. One woman, one
office, one full frame, each time.

Render each at 16:9 and at the highest resolution available.

The same woman must appear in all twelve: same face, same pink-blonde wavy hair
with honey highlights, same soft pink blazer over a pink top, same layered gold
chains and pearl-drop earrings. Consistency across the set matters more than any
single image being perfect.

STYLE BLOCK — apply to every image, unchanged:
A warm luxury office at dusk in pink, cream, rose-gold and deep navy. Floor-to-
ceiling windows with a city skyline at sunset behind her — pink and lavender sky,
lit towers. Pink roses in a rose-gold vase, lit candles, gold accents, glossy dark
marble surfaces. Cinematic warm lighting, soft shadows, shallow depth of field.
Photographic and editorial, not illustrated. Medium shot, waist up, her face
clearly visible and well lit. Leave clean space around her — the frame will be
cropped later.

Now render these twelve, one at a time:

SET A — the working day
1.  CEO — seated at a clean desk, hands clasped in front of her, composed and
    faintly pleased with herself, looking straight at camera.
2.  MARKETING — a notebook open, pen resting at her lips, thinking, looking
    slightly off camera.
3.  SALES — phone held to her ear, listening, patient half-smile, laptop open
    beside her.
4.  ADMIN — head propped on one hand, writing in a planner, tired around the
    eyes, desk covered in paper.
5.  CONTENT — at a laptop with a ring light and a camera on a tripod beside her,
    rubbing her temple, exhausted, faintly wincing. It is late.
6.  OPERATIONS — holding a tablet, scrolling, brow drawn, weary, filing shelves
    behind her.

SET B — the same six offices, same woman, but relieved
7.  CEO — leaning back, relaxed, a small knowing smile, hands open.
8.  MARKETING — notebook closed, pen down, calm and still.
9.  SALES — phone face down on the desk, shoulders dropped, at ease.
10. ADMIN — sitting up straight, hands away from her face, planner closed,
    unhurried, desk clear.
11. CONTENT — laptop closed, ring light off, leaning back, quietly amused.
12. OPERATIONS — tablet set down, arms relaxed, watching something work,
    calm and satisfied.

Set B is the same rooms and the same wardrobe as Set A. The only thing that
changes is that she is no longer carrying it. Do not restyle her, do not change
the rooms, do not brighten the set — the relief is in her body, not the lighting.
```

---

## WHICH IMAGE SAYS WHICH LINE

Full script with directions is in `08-six-panel-heygen.md`. This is the index.

| Image | Panel | Act | Line |
|---|---|---|---|
| 1 | CEO | 1 | "I am the Chief Executive Officer of this company. I have business cards and everything." |
| 2 | MARKETING `[OPT]` | 1 | "She also writes the emails. All of them." |
| 3 | SALES `[OPT]` | 1 | "And makes the calls. I am on hold right now. Still on hold." |
| 4 | ADMIN | 1 | "I have rescheduled the same meeting since Tuesday. It is Thursday." |
| 5 | CONTENT | 1 | "I am filming this at midnight. It is not going well." |
| 6 | OPERATIONS | 1 | "Somebody has to approve this. There is nobody else." |
| 1 | CEO | 2 | "Six offices. One woman. Same coffee. So what is this business worth on a day I do not show up?" |
| 1 | CEO | 3 | "Nothing. That is what it was worth." |
| 7 | CEO | 4 | "Now watch." |
| 10 | ADMIN | 4 | "The calendar runs itself. I approve the exceptions." |
| 11 | CONTENT | 4 | "The drafts are waiting for me when I get here. I decide what is true." |
| 12 | OPERATIONS | 4 | "Nothing waits on me anymore. It waits FOR me." |
| 8 | MARKETING `[OPT]` | 4 | "The words are mine. The typing is not." |
| 9 | SALES `[OPT]` | 4 | "I stopped being on hold. Now I am on the calls that are worth my voice." |
| 7 | CEO | 4 close | "I did not get replaced. I GOT RELIEVED. Every one of those rooms still answers to a human. That human is me. HUMAN-LED. AGENT-POWERED. HUMAN INTELLIGENCE FIRST. AI TECH LAST." |

Acts 2 and 3 reuse image 1 — the CEO is already on screen and does not change until Act 4.

---

## CHECK BEFORE YOU HAND THEM TO ME

- [ ] Twelve separate files. No grids.
- [ ] Same face in all twelve. If one drifts, regenerate that one — do not settle.
- [ ] Face at least 400 px tall in each.
- [ ] Set B genuinely reads *relieved*, not just brighter. That contrast is the whole video.
