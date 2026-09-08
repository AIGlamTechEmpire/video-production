# Connectors & MCP — how to wire this up once and stop thinking about it

## The thing that trips everybody up

There are **two separate places** a connector can live, and they do not talk to each other.

| | claude.ai Connectors | Local CLI MCP servers |
|---|---|---|
| **Where you set it up** | claude.ai → Settings → Connectors | `claude mcp add` in your Mac terminal |
| **Where it works** | claude.ai, mobile, and remote sessions (like this one) | Claude Code in your own terminal |
| **How you authorize** | Click "Connect", sign in | `claude mcp login <name>` |
| **What you have there now** | HyperFrames by HeyGen, Syncly Social | *(nothing yet)* |

Adding HeyGen in one place does **not** add it to the other. If you want it everywhere,
do both. That is not a bug, it is just how the two surfaces are separated.

---

## Right now: two connectors are attached but not authorized

`HyperFrames_by_HeyGen` and `Syncly_Social` showed up on this session, and both came back
**needing authorization**. A remote session cannot run a sign-in flow — there is no browser here
to hand you, and nobody should ever be pasting auth codes into a chat window.

**Fix it here:** claude.ai → **Settings → Connectors** → find each one → **Connect** → sign in.

Then start a fresh session. Their tools will be live and I can drive HeyGen directly instead of
handing you a render list.

> Until that is done, HeyGen renders stay manual. The build in
> `projects/bleed-feed-need/08-six-panel-heygen.md` runs fine by hand either way.

---

## The fast path for your terminal

### One server, one line

If you only want Zapier on your Mac, you do not need a script:

```bash
claude mcp add --transport http zapier "https://mcp.zapier.com/api/mcp/s/YOUR_TOKEN/mcp" -s user
claude mcp login zapier
```

`-s user` is the part that matters — it makes the server available in **every** project on your
machine, not just the folder you happened to be standing in.

### More than one, or you want it repeatable

```bash
cp .env.mcp.example .env.mcp     # then paste your URLs in
./scripts/setup-mcp.sh --dry-run # see what it would do, secrets redacted
./scripts/setup-mcp.sh           # do it
```

| Command | What it does |
|---|---|
| `./scripts/setup-mcp.sh` | Adds every server that has a URL filled in, skips the blanks |
| `./scripts/setup-mcp.sh --dry-run` | Prints the commands with the tokens redacted. Safe to screenshot. |
| `./scripts/setup-mcp.sh --list` | Shows what is connected and health-checks it |
| `./scripts/setup-mcp.sh --remove` | Takes them back out |

It is safe to run twice — it clears an existing entry before re-adding, so nothing doubles up.

---

## Getting your Zapier URL

1. Go to **https://mcp.zapier.com** and sign in.
2. Create a server. Name it something you will recognize in six months.
3. **Add the actions you actually want exposed** — HeyGen, WordPress, ChatGPT, GoHighLevel,
   whatever you are running. Zapier only exposes what you explicitly turn on, so if a tool is
   missing later, this is the screen to come back to.
4. Copy the server URL into `ZAPIER_MCP_URL` in `.env.mcp`.

**That URL is a password.** Your auth token is baked into the path. Anybody who has it can run
your Zaps. It goes in `.env.mcp`, which is gitignored — never in a commit, a screenshot, or a
message. If it ever gets out, rotate the server in Zapier; the old URL dies with it.

---

## Adding a new server later

One line in `scripts/setup-mcp.sh`:

```bash
SERVERS=(
  "zapier|ZAPIER_MCP_URL|-"
  "heygen|HEYGEN_MCP_URL|HEYGEN_API_KEY"
  "yournewthing|YOURNEWTHING_MCP_URL|-"      # "-" means no API key header
)
```

Add the matching variable to `.env.mcp`, re-run the script. That is the whole process.

---

## When something says "Failed to connect"

| What it says | What it means |
|---|---|
| `! Needs authentication` | Normal on a fresh add. Run `claude mcp login <name>`. |
| `403 / rejected the Authorization header` | The API key is wrong for that endpoint, or the server wanted OAuth instead of a key. Clear the key from `.env.mcp` and let it use OAuth. |
| `no rule or allowlist entry allows host` | The URL host is wrong — usually a typo or a stale endpoint. |
| Nothing at all in `/mcp` | You added it at `local` scope from a different folder. Re-run with `-s user`. |

`claude mcp get <name>` shows one server's full config and health, which is usually faster than
guessing.
