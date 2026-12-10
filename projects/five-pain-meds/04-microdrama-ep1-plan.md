# Microdrama Episode 1 — Plan (pasted from ChatGPT, kept as received)

Status: **waiting on reference images.** No generation has been run from this plan.

## Rules carried in the paste
- Episode 1 ends on a cliffhanger. **Do not reveal the diagnosis until Episode 2.**
- The hospital bedrail opening is a *proposed* cinematic reconstruction. Everything else keeps the
  established storyline, wardrobe and character references.
- Business CTA goes in the Facebook post description, **not** inside the film.

## Beat map (timecodes as pasted — the 0:00–0:15 block was not in the paste)
| Time | Beat |
|---|---|
| 0:00–0:15 | **MISSING from paste.** Presumably the opening that sets up "Baby, I thought I was unstoppable." |
| ~0:xx, 2–3s | The interruption: sudden flash of the hospital bed, heart monitor sounds. VO: "Monday humbled me!" |
| 15–20s | Cinematic orbit around Pinky, smiling and enjoying life. Monday morning in the luxurious penthouse bedroom. Abrupt music cut. |
| 20–25s | She jumps out of bed, clutching her side in pain. Dramatic environmental sounds. |
| 25–30s | Hospital room. Doctor approaches the bed with the diagnosis. VO: "I was NOT prepared for!" |
| End | Cliffhanger. Cut before the diagnosis. |

Spoken lines in the paste: "Baby, I thought I was unstoppable." / "Monday humbled me!" / "I was NOT prepared for!"

## Facebook post description (as pasted)
> Real experience. Cinematic storytelling. AI-powered production.
>
> This microdrama is based on my recent hospital experience, creatively reconstructed using AI.
>
> Imagine what we could do with YOUR business story.
>
> AI GlamTech Empire™ — We turn your stories into cinematic microdramas that give people a reason to stop scrolling, watch and connect with your brand.

## Needed from Pinky before generating
1. Pinky reference image(s) — face and wardrobe for the penthouse scenes.
2. Penthouse bedroom reference.
3. Hospital room / bed reference.
4. Doctor reference (or say to generate one).
5. The missing 0:00–0:15 beat, or confirm it should be built from the lines above.
6. Whether this replaces the earlier 15s hook clip (`hf_20261210_154826_2d656778…`) or both are kept.

## Notes
- The earlier clip was cut from her own hook text and opens differently ("This is a video about my sudden
  visit to the hospital…"). It does not match this plan's opening.
- Seedance 2.5 quote for a 15s 1080p 9:16 clip was 240 credits. A 30s episode in two clips is about 480.

## Episode 1 — generated (Seedance 2.5, 1080p, 9:16, 480 credits)
- Clip A (0–15s) job `b92a9157-42b8-4d77-b7fe-bd4be61afe8b`: penthouse strut in rhinestone denim + SASSY tote, "Baby, I thought I was unstoppable." → hospital flash → "Monday humbled me!"
- Clip B (15–30s) job `b9d8c883-d330-41bc-9205-d2a58b499d1b`: Monday morning, clutches side, hospital room, doctor, "I was NOT prepared for!"
- Stitched: `assets/ep1-full.mp4`
- References used: denim-suit photo, SASSY bag photo. Not used yet: Volvo EX90 (3 photos), Tracy photo.
- Tracy for Ep 2: casual denim, **not** the green suit.
- Known issue: in the hospital scene her face and hair drift from the reference (hair pulled back, a different look).

## The series — three episodes (Pinky's direction, 2026-12-10)
Every episode opens with a hook and ends on a cliffhanger. 16:9, 480p, 30s clips (90 credits each at 480p). Confirm before every generation.

| Ep | Job | Hook | Cliffhanger |
|---|---|---|---|
| 1 | The hospital story | "Baby, I thought I was unstoppable." | Doctor at the bed, "I was NOT prepared for!" Diagnosis not revealed. |
| 2 | The reveal and coming home | The diagnosis, plain and funny. Tracy (casual denim) and the Volvo ride home. | Home in bed, pain still bad: "Five pain meds and I still could not keep up with my own recovery..." |
| 3 | Her business: skills inside agents | Her at home in bed, phone in hand. A cuddly futuristic assistant pops out of the phone. | Tease: "Imagine what we could do with YOUR business story." CTA goes in the post description, not the film. |

### Episode 3 content (from Pinky, in her words, not invented)
- Her point: **use skills inside agents, not just agents.** A marketing agent can run three different skills.
- Her proof: after the hospital she used the **Muse** app as a medical assistant.
  - It built her a calendar to take her medication on schedule after she was released.
  - It set alarms that woke her in the night for doses.
  - She spoke to it by voice, e.g. "Hey Muse, I didn't take my pill last night." It then re-planned the schedule, so she never had to track it in her head.
  - It gave her phone numbers and offered to call them.
  - It made her a picture schedule (not interactive; she says it could have been).
  - Her line: "It's like I got a nurse sitting right next to my bed."
- Visual idea: she is in bed at home, looks at her phone, and a cuddly, adorable, futuristic assistant (teddy-bear feel) pops out of the phone and stands beside her, even massaging her shoulder.
- Needed from Pinky: Muse screenshots and the schedule image it made.

### Guardrails for Ep 3
- The pain-level rule ("don't take it unless your pain is a 7 to 10") was Muse repeating her own instructions. In the film, frame it as "it kept my schedule and my doctor's instructions straight," and do not present it as medical advice to viewers. Add a plain line: "Not medical advice, ask your doctor."
- Only show Muse features she listed. Do not invent others.
- Use real screenshots for the Muse screens, not AI-made fakes.

### Update: the assistant already exists (from Pinky's Muse screenshots)
- The assistant in Muse is **Ting Ting**: a soft, cream-colored plush-style character with a pink knit scarf and a small gold star. Use this exact character for the Episode 3 "pops out of the phone" shot, not a new design.
- Need the original, full-size Ting Ting image from Pinky. The screenshot only shows a small round profile crop.
- Pinky's screenshots and pill-schedule image show private medical details (medication names and times, symptoms). Do not put those in the repo. Before any of it appears on screen, crop or blur the drug names, symptoms and doses, and show only the look and feel of the app.
