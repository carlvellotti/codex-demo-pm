Reddit MCP Setup

Overview
- This repo includes an example MCP config for Codex CLI and a helper script to place it in `~/.codex/mcp-config.json`.
- You need Reddit API credentials (create an app at https://www.reddit.com/prefs/apps).

Steps
1) Create Reddit app credentials (script/web app):
   - Capture `client_id`, `client_secret`, username, and password
   - Create a `user_agent` string like `codex-cli-demo/0.1 by <your-username>`

2) Configure Codex MCP:
   - Open `.codex/mcp-config.example.json` and fill in the env values
   - Option A: Copy manually to `~/.codex/mcp-config.json`
   - Option B: Run `scripts/setup_mcp_reddit.sh` to create the file if it doesn't exist

3) Ensure the server binary is available:
   - The example uses `npx -y mcp-server-reddit` and needs no global install
   - Alternatively: `npm i -g mcp-server-reddit` and set `command: "mcp-server-reddit"`

4) Restart Codex CLI
- Codex will read `~/.codex/mcp-config.json` and register the `reddit` MCP server.

Troubleshooting
- If Codex cannot start the server, try running `npx -y mcp-server-reddit` directly to see errors
- Verify credentials and `REDDIT_USER_AGENT` formatting
- If you already have other MCP servers in `~/.codex/mcp-config.json`, merge the `reddit` entry instead of overwriting

