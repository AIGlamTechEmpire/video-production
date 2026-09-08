# video-production

Production repo for Pinky Floyd — scripts, run sheets, edit specs, and generation prompts
for keynote and short-form video.

## Layout

```
projects/<project-name>/
  01-…-master.md        the directed script — the single source of truth
  02-…-clean.txt        spoken words only, generated, teleprompter-safe
  03-run-sheet.md       timed section breakdown, generated
  04-…-cutdowns.md      short-form clips derived from the master
  05-cta-kit.md         the ask, in every format it needs to exist in
  06-video-edit-spec.md speed, music bed, captions, export
  07-…-prompts.md       generation prompts and model settings
  08-…-heygen.md        avatar render lists and composite specs
  assets/               images, audio, reference frames
scripts/
  build_scripts.py      regenerates 02 and 03 from 01
```

## The one rule

**Only edit `01-…-master.md`.** The teleprompter file and the run sheet are generated from it:

```bash
python3 scripts/build_scripts.py projects/<project-name>
```

Hand-editing the generated files means the words she reads on camera drift away from the words
that were timed and directed. Run the builder instead.

## Projects

| Project | What it is | Runtime |
|---|---|---|
| [`bleed-feed-need`](projects/bleed-feed-need) | Keynote: what is this business worth on a day you do not show up? Plus the six-office panel video. | 7:00 + 1:38 + 6 clips |
