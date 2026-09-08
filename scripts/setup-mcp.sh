#!/usr/bin/env bash
#
# setup-mcp.sh — wire MCP servers into the Claude Code CLI in one command.
#
#   ./scripts/setup-mcp.sh              add everything configured in .env.mcp
#   ./scripts/setup-mcp.sh --dry-run    show the commands without running them
#   ./scripts/setup-mcp.sh --list       show what is currently connected
#   ./scripts/setup-mcp.sh --remove     tear the servers back out
#
# Secrets live in .env.mcp, which is gitignored. Nothing secret is ever written
# to a file this script creates, and nothing secret is printed to the terminal.
#
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ENV_FILE="$REPO_ROOT/.env.mcp"
SCOPE="user"          # user = available in every project on this machine

# name | env var holding the URL | env var holding the API key (or "-" for none)
SERVERS=(
  "zapier|ZAPIER_MCP_URL|-"
  "heygen|HEYGEN_MCP_URL|HEYGEN_API_KEY"
)

bold()  { printf '\033[1m%s\033[0m\n' "$*"; }
warn()  { printf '\033[33m%s\033[0m\n' "$*"; }
ok()    { printf '\033[32m%s\033[0m\n' "$*"; }
die()   { printf '\033[31m%s\033[0m\n' "$*" >&2; exit 1; }

DRY_RUN=0
MODE="add"
for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY_RUN=1 ;;
    --list)    MODE="list" ;;
    --remove)  MODE="remove" ;;
    -h|--help) sed -n '3,10p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *)         die "Unknown option: $arg  (try --help)" ;;
  esac
done

command -v claude >/dev/null 2>&1 \
  || die "The 'claude' CLI is not on your PATH. Install Claude Code first, then re-run."

if [[ "$MODE" == "list" ]]; then
  bold "Configured MCP servers"
  claude mcp list
  exit 0
fi

if [[ "$MODE" == "remove" ]]; then
  for entry in "${SERVERS[@]}"; do
    name="${entry%%|*}"
    if claude mcp get "$name" >/dev/null 2>&1; then
      claude mcp remove "$name" -s "$SCOPE" >/dev/null 2>&1 || claude mcp remove "$name" >/dev/null 2>&1 || true
      ok "removed $name"
    fi
  done
  exit 0
fi

# ── add ────────────────────────────────────────────────────────────────────
[[ -f "$ENV_FILE" ]] || die "No .env.mcp found.

  cp .env.mcp.example .env.mcp

then open it and paste your server URLs in. Nothing gets added until it has one."

# shellcheck disable=SC1090
set -a; source "$ENV_FILE"; set +a

added=()
skipped=()

for entry in "${SERVERS[@]}"; do
  IFS='|' read -r name url_var key_var <<< "$entry"
  url="${!url_var:-}"
  key=""
  [[ "$key_var" != "-" ]] && key="${!key_var:-}"

  if [[ -z "$url" ]]; then
    skipped+=("$name — $url_var is empty in .env.mcp")
    continue
  fi
  if [[ "$url" == *REPLACE_ME* ]]; then
    skipped+=("$name — $url_var still has the placeholder in it")
    continue
  fi
  if [[ "$url" != https://* ]]; then
    die "$url_var must be an https:// URL. Got something else — check for a stray quote or a copied newline."
  fi

  cmd=(claude mcp add --transport http "$name" "$url" -s "$SCOPE")
  [[ -n "$key" ]] && cmd+=(-H "Authorization: Bearer $key")

  if [[ $DRY_RUN -eq 1 ]]; then
    # Redact both the URL token and the key — this line is safe to screenshot
    printf '  would run: claude mcp add --transport http %s https://…REDACTED… -s %s' "$name" "$SCOPE"
    [[ -n "$key" ]] && printf ' -H "Authorization: Bearer …REDACTED…"'
    printf '\n'
    continue
  fi

  # Idempotent: adding over an existing entry errors, so clear it first
  claude mcp get "$name" >/dev/null 2>&1 && claude mcp remove "$name" -s "$SCOPE" >/dev/null 2>&1 || true

  if "${cmd[@]}" >/dev/null 2>&1; then
    ok "added $name"
    added+=("$name")
  else
    warn "could not add $name — run this to see the real error:"
    warn "  claude mcp add --transport http $name \"\$$url_var\" -s $SCOPE"
  fi
done

if [[ ${#skipped[@]} -gt 0 ]]; then
  echo
  bold "Skipped"
  printf '  %s\n' "${skipped[@]}"
fi

[[ $DRY_RUN -eq 1 ]] && exit 0

echo
bold "Configured MCP servers"
claude mcp list || true

if [[ ${#added[@]} -gt 0 ]]; then
  echo
  bold "One more step — sign in to what you just added:"
  printf '  claude mcp login %s\n' "${added[@]}"
  cat <<'NEXT'

That opens a browser. On a machine with no browser, add --no-browser and paste
the redirect URL back when it asks.

Then open Claude Code and run /mcp to confirm everything shows connected.
NEXT
fi
