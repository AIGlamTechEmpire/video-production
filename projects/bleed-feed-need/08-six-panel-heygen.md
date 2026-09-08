# SIX OFFICES — The Panel Video (HeyGen Build)

The grid image, alive. Each office takes a turn. Runtime **1:38**, or **0:58** on the short cut.

**The mechanic the picture already handed you:** your top row is composed. Your bottom row is
exhausted. That is the whole argument in one frame — nobody has to explain it.

**Where it lands:** `HUMAN-LED. AGENT-POWERED. HUMAN INTELLIGENCE FIRST. AI TECH LAST.`

> **Building this without HeyGen?** See [`09-six-panel-higgsfield.md`](09-six-panel-higgsfield.md).
> Same script, Higgsfield/Seedance panels plus your own recorded voiceover. At panel size lip sync
> is invisible, so that route is arguably the better one. The composite spec at the bottom of this
> file applies to both.

---

## THE BUILD IN ONE PARAGRAPH

Every panel gets **two lines** — a funny one on the way down, a powerful one on the way back up.
Act 1 they complain. Act 2 you ask the question. Act 3 the lights go out and the question answers
itself. Act 4 they come back on, and every one of them says the thing they can say now that they
are agent-powered. Same six boxes. Same woman. Completely different building.

**Speaking panels:** CEO · ADMIN · CONTENT · OPERATIONS — the four you named.
**MARKETING and SALES** have lines written too, marked `[OPT]`, so no panel sits dead if you keep
all six. Cut both and the runtime drops to 1:12 with the four you asked for.

---

# ACT 1 — THE ROLL CALL (0:00 – 0:42)

*All six panels up, non-speaking panels dimmed to 40%. Speaker at 100% with the gold border lit.*

### CEO — `0:00`
> I am the Chief Executive Officer of this company.
> [ ... BEAT. FULLY SATISFIED ... ]
> I have business cards and everything.

### MARKETING `[OPT]` — `0:07`
> She also writes the emails.
> [ ... FLAT ... ]
> All of them.

### SALES `[OPT]` — `0:13`
> And makes the calls. // I am on hold right now.
> [ ... BEAT. GLANCE AT THE PHONE ... ]
> Still on hold.

### ADMIN — `0:20`
> [ ... TIRED. NOT DEFEATED. TIRED ... ]
> I have rescheduled the same meeting since Tuesday.
> It is Thursday.

### CONTENT — `0:27`
> I am filming this at midnight.
> [ ... LOOK DEAD INTO THE LENS. THIS IS THE LAUGH ... ]
> It is not going well.

### OPERATIONS — `0:34`
> Somebody has to approve this.
> [ ... BEAT ... ]
> There is nobody else.

---

# ACT 2 — THE QUESTION (0:42 – 0:55)

*All six snap to 100% at once. Then five hold still, CEO speaks.*

### CEO
> Six offices. // One woman. // Same coffee.
> [ ... PAUSE ... ]
> SO WHAT IS THIS BUSINESS WORTH // ON A DAY I DO NOT SHOW UP?

---

# ACT 3 — THE ANSWER (0:55 – 1:04)

*Panels cut to black one at a time, 0.4 sec apart: OPERATIONS, CONTENT, ADMIN, SALES, MARKETING.
CEO is the last one lit, alone in the dark grid.*

### CEO
> [ ... VERY QUIET. NO PERFORMANCE ... ]
> Nothing.
> [ ... PAUSE. LET THE DARK SIT ... ]
> That is what it was worth.

---

# ACT 4 — HUMAN-LED. AGENT-POWERED. (1:04 – 1:38)

*Panels relight one at a time. Same rooms. Same woman. **Composed** now — laptop closed, leaning
back, the work already done. Headline and footer change here (see the Design Change below).*

### CEO — `1:04`
> [ ... SMALL. ALMOST A DARE ... ]
> Now watch.

### ADMIN — `1:08`
> The calendar runs itself.
> [ ... BEAT ... ]
> I approve the exceptions.

### CONTENT — `1:14`
> The drafts are waiting for me when I get here.
> [ ... THIS IS THE POWER LINE. SLOW DOWN ... ]
> I decide what is true.

### OPERATIONS — `1:20`
> Nothing waits on me anymore.
> [ ... LIFT ... ]
> It waits FOR me.

### MARKETING `[OPT]` — `1:26`
> The words are mine.
> [ ... FLAT ... ]
> The typing is not.

### SALES `[OPT]` — `1:30`
> I stopped being on hold.
> Now I am on the calls that are worth my voice.

### CEO — CLOSE `1:34`
> I did not get replaced.
> [ ... PAUSE ... ]
> I GOT RELIEVED.
> Every one of those rooms still answers to a human.
> [ ... BEAT ... ]
> That human is me.
> [ ... LIFT. FINAL ... ]
> HUMAN-LED. // AGENT-POWERED.
> HUMAN INTELLIGENCE FIRST. // AI TECH LAST.

---

## THE DESIGN CHANGE AT 1:04

You already built this — the text just swaps. Nothing else in the frame moves.

| | Acts 1–3 | Act 4 |
|---|---|---|
| **Headline** | What is this business worth on a day you don't show up? | **Human-led. Agent-powered.** |
| **Footer** | SAME BUILDING. SAME PERSON. EVERY OFFICE. | **HUMAN INTELLIGENCE FIRST. AI TECH LAST.** |

Cross-dissolve both, 0.5 sec, on "Now watch." Keep the identical gold and pink type treatment —
the audience should feel the sentence change without noticing the graphic change.

---

# THE HEYGEN BUILD

> **Straight answer first:** I cannot drive HeyGen from this session — there is no HeyGen or
> Zapier connector attached here. Everything below is the exact build so you can run it in the
> HeyGen UI in about twenty minutes. If you want it automated, attach a Zapier connector with
> HeyGen enabled and I will wire it.

## Step 1 — Six avatars from six panels

Use **Photo Avatar (Avatar IV)**, one per panel. It animates a still, which is exactly what you have.

**Source image quality is the whole ballgame.** HeyGen wants the face **at least 400 px tall**.
Cropped straight out of the grid, each face is roughly 90 px — that will come back soft and
plastic-looking, and no amount of prompting fixes it.

Two ways to get there, best first:

1. **Use the six original full-res renders** — the ones you generated before compositing them into
   the grid. Each is already a full frame. This is the clean path.
2. **Crop and upscale** — crop each panel, then upscale 4× before uploading. Send me the panel
   crops and I will run them through the upscaler here and hand you six HeyGen-ready stills.

## Step 2 — One voice, cloned

Build a **HeyGen Voice Clone** from 2–3 minutes of clean audio of you talking — pull it from the
keynote recording. Use that same clone on all six panels.

Six panels in six different stock voices sounds like six different women, and the entire joke is
that it is one woman. Do not skip this.

| Panel | Voice speed | Why |
|---|---|---|
| CEO | 1.00 | Baseline. She is fine. |
| MARKETING / SALES | 1.00 | Still holding it together. |
| ADMIN / OPERATIONS | **0.95** | Tired reads as slow. |
| CONTENT | **0.92** | The midnight panel. Drag it. |
| **All Act 4 lines** | **1.00** | Composure returns with the pace. |

## Step 3 — Render settings, all clips

| Setting | Value |
|---|---|
| Aspect | 16:9 |
| Resolution | **1080p** — requires Creator plan or above; the free tier caps at 720p and burns a watermark |
| Format | MP4, H.264 |
| Background | **Keep the photo background.** Do not remove it — each office is the set. |
| HeyGen captions | **Off.** Captions get burned in the edit so all six match. |
| HeyGen background music | **Off.** Your album bed goes on in the edit, per `06-video-edit-spec.md`. |

## Step 4 — The render list

Render each line as its own clip. Do not batch a panel's Act 1 and Act 4 lines into one render —
you need to cut between them and the emotional register is different.

| # | Panel | Act | Line starts | Length |
|---|---|---|---|---|
| R01 | CEO | 1 | "I am the Chief Executive Officer…" | ~7s |
| R02 | MARKETING `[OPT]` | 1 | "She also writes the emails." | ~6s |
| R03 | SALES `[OPT]` | 1 | "And makes the calls…" | ~7s |
| R04 | ADMIN | 1 | "I have rescheduled the same meeting…" | ~7s |
| R05 | CONTENT | 1 | "I am filming this at midnight." | ~7s |
| R06 | OPERATIONS | 1 | "Somebody has to approve this." | ~8s |
| R07 | CEO | 2 | "Six offices…" | ~13s |
| R08 | CEO | 3 | "Nothing." | ~9s |
| R09 | CEO | 4 | "Now watch." | ~4s |
| R10 | ADMIN | 4 | "The calendar runs itself." | ~6s |
| R11 | CONTENT | 4 | "The drafts are waiting…" | ~6s |
| R12 | OPERATIONS | 4 | "Nothing waits on me anymore." | ~6s |
| R13 | MARKETING `[OPT]` | 4 | "The words are mine." | ~4s |
| R14 | SALES `[OPT]` | 4 | "I stopped being on hold." | ~4s |
| R15 | CEO | 4 close | "I did not get replaced." | ~18s |

**15 renders with all six panels. 11 if you drop MARKETING and SALES.**

## Step 5 — The Act 4 look

Act 4 needs her *composed* in the bottom-row rooms, and your source stills have her exhausted there.

- **Cheap and it works:** reuse the same avatar and carry the shift in the grade — Act 1 bottom row
  pushed cooler and 15% darker, Act 4 warmed and lifted, plus the voice speed change above. The
  audience reads the change as mood, not as a different photo.
- **Better, if you have the budget:** generate three new stills — ADMIN, CONTENT, OPERATIONS,
  same rooms, same wardrobe, **leaning back, laptop closed, calm** — and build three more Photo
  Avatars for Act 4 only. Worth it. The visual payoff is the argument.

---

# THE COMPOSITE

**Canvas:** 1920 × 1080. Drop your grid image in as the bottom layer and **lock it** — that is your
alignment reference and your background all in one.

**Panel positions** (fractions of canvas, starting values — snap to the locked reference layer):

| Panel | x | y | w | h |
|---|---|---|---|---|
| CEO | 0.152 | 0.185 | 0.232 | 0.255 |
| MARKETING | 0.390 | 0.185 | 0.232 | 0.255 |
| SALES | 0.628 | 0.185 | 0.232 | 0.255 |
| ADMIN | 0.152 | 0.505 | 0.232 | 0.255 |
| CONTENT | 0.390 | 0.505 | 0.232 | 0.255 |
| OPERATIONS | 0.628 | 0.505 | 0.232 | 0.255 |

Each HeyGen clip is 1920 × 1080 dropping into a box about 445 × 275 — so you have roughly 4× the
pixels you need. Scale down, never up, and reframe each one on her face inside its box.

**Speaking state:**

| | Speaking | Waiting | Dark (Act 3) |
|---|---|---|---|
| Brightness | 100% | 40% | 0% |
| Saturation | 100% | 70% | — |
| Gold border | lit, +20% glow | flat | off |
| Audio | full | muted | muted |

Transition between states: 0.25 sec dissolve. Any faster and it strobes; any slower and it drags.

**Audio:** only the speaking panel is unmuted, ever. Album bed underneath the whole thing at the
levels in `06-video-edit-spec.md`. **Cut the music out completely for Act 3** — the panels going
dark should be silent. Bring it back on "Now watch."

**Captions:** burned in, per the caption rules in `06`. Accent the hit words in hot pink:
*RELIEVED · HUMAN-LED · AGENT-POWERED · FIRST · LAST.*

---

# THE 58-SECOND CUT

For Reels and TikTok. Same renders, fewer of them.

| Keep | Drop |
|---|---|
| R01 CEO Act 1 | R02, R03 — Marketing and Sales entirely |
| R05 CONTENT Act 1 *(the laugh — never cut this)* | R04 ADMIN Act 1 |
| R06 OPERATIONS Act 1 | R07 — trim to just the question line |
| R07 CEO Act 2 (question only) | R10, R13, R14 |
| R08 CEO Act 3 | |
| R09 CEO "Now watch" | |
| R11 CONTENT Act 4, R12 OPERATIONS Act 4 | |
| R15 CEO close | |

Open cold on **"I am filming this at midnight. It is not going well."** — lead with the laugh,
then back up to the CEO line. Strangers give you three seconds; spend them on the funny one.

---

# CHECKLIST

- [ ] Six full-res source stills (originals, or crops upscaled 4×)
- [ ] HeyGen Voice Clone built from the keynote audio
- [ ] Six Photo Avatars created
- [ ] Creator plan active — otherwise the export is 720p with a watermark
- [ ] 15 clips rendered (or 11)
- [ ] Three "composed" Act 4 stills — optional, high payoff
- [ ] Headline and footer swap graphics built
- [ ] Album bed dropped into `assets/`
