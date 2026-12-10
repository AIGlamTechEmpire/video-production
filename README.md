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
  setup-mcp.sh          wires MCP servers into the Claude Code CLI
docs/
  CONNECTORS.md         how connectors and MCP are set up here
```

## Setup

```bash
cp .env.mcp.example .env.mcp   # paste your MCP server URLs in
./scripts/setup-mcp.sh         # --dry-run first if you want to see it
```

See [`docs/CONNECTORS.md`](docs/CONNECTORS.md) — it covers the difference between claude.ai
connectors and local CLI servers, which is the part that catches people out.

## Standing rule: video is always 16:9

Every generated video is **16:9 (landscape)**. Never 9:16 unless Pinky asks for a specific vertical cut.

Every generation is the **lowest resolution (480p)**, never 720p or 1080p, unless Pinky asks for a final high-res render.

**Confirm before creating.** Quote the credit cost and get Pinky's yes before every generation. Never start one on her behalf.

On every shot: Pinky wears her **PF diamond-and-pearl earrings**, and her face and rose-gold wavy hair stay locked to her face reference photos.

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
| [`five-pain-meds`](projects/five-pain-meds) | Storytime: a sudden ER visit, five pain medications, and why you go. | ~2:30, or two parts of ~1:00 |
