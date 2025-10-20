#!/usr/bin/env bash
set -euo pipefail

# Simple helper to install a Codex CLI-compatible MCP config for the Reddit server.

CONFIG_DIR="$HOME/.codex"
CONFIG_FILE="$CONFIG_DIR/mcp-config.json"
EXAMPLE_SOURCE="$(cd "$(dirname "$0")/.." && pwd)/.codex/mcp-config.example.json"

echo "Preparing Codex MCP config directory: $CONFIG_DIR"
mkdir -p "$CONFIG_DIR"

if [[ -f "$CONFIG_FILE" ]]; then
  echo "Found existing $CONFIG_FILE"
  echo "- If you already have other MCP servers configured, manually merge them with the reddit entry from:"
  echo "  $EXAMPLE_SOURCE"
  echo "- Skipping overwrite to avoid losing your existing config."
else
  echo "No existing config; copying example to $CONFIG_FILE"
  cp "$EXAMPLE_SOURCE" "$CONFIG_FILE"
  echo "Wrote $CONFIG_FILE"
fi

cat << 'NOTE'

Next steps:
1) Edit the config and fill in Reddit API credentials:
   - $CONFIG_FILE

   Required env vars:
   - REDDIT_CLIENT_ID
   - REDDIT_CLIENT_SECRET
   - REDDIT_USERNAME
   - REDDIT_PASSWORD
   - REDDIT_USER_AGENT (e.g., "codex-cli-demo/0.1 by <your-username>")

2) Ensure the MCP server is available (choose one):
   - Use npx (recommended in example): no install needed
   - Or install globally: npm i -g mcp-server-reddit

3) Restart Codex CLI to pick up the config.

NOTE

echo "Done."

