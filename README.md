# Codex CLI Demo for Product Managers

This repository contains all the materials needed for a comprehensive Codex CLI demo targeted at product managers. It demonstrates how PMs can use Codex to streamline workflows, analyze data, create documentation, and more.

## What's Inside

### Demo Script
- **CODEX.md** - Complete demo script with talking points and exact commands for presenting Codex CLI capabilities

### Company Context
- **docs/taskflow-business-info.md** - Fictional TaskFlow company profile (B2B SaaS task management)

### User Research Materials
- **data/user-interviews/** - 3 realistic interview transcripts from different sectors:
  - Healthcare (Dr. Ravi Patel)
  - Retail (Marcus Thompson)
  - Finance (Jennifer Wu)

### Meeting Notes
- **data/meeting-notes/** - 3 messy meeting transcripts for summarization practice:
  - Product Strategy Sync
  - Engineering Sprint Planning
  - Customer Advisory Board Q1 2025

### Templates
- **templates/meeting-notes-summary-template.md** - Template for summarizing meeting notes
- **templates/prd-template.md** - TaskFlow's standard PRD template
- **templates/socratic-questioning-prompt.md** - AI prompt that uses Socratic method to help PMs think through PRDs

### Example PRDs
- **docs/example-prds/taskflow-voice-chat-prd.md** - Voice conversation interface PRD
- **docs/example-prds/taskflow-offline-mode-prd.md** - Mobile offline mode PRD
- **docs/example-prds/taskflow-smart-templates-prd.md** - Task template library PRD

## Installation

### Prerequisites
- Node.js 16+ installed
- npm package manager
- OpenAI API key (for Codex CLI)

### Install Codex CLI

```bash
npm install -g openai-codex-cli
```

### Verify Installation

```bash
codex --version
```

### Start Codex

```bash
# Start interactive session
codex

# Start with specific model
codex --model gpt-4-turbo

# Start in YOLO mode (skips most permission prompts)
codex --yolo
```

## Demo Overview

The demo covers these key areas:

1. **Installation** - Getting Codex CLI up and running
2. **Basic Commands** - Essential Codex CLI commands and model selection
3. **File Search & Reading** - Analyzing user interviews across sectors
4. **Web Search** - Comparing Codex CLI vs Claude Code for PMs
5. **Permission Model** - Understanding --yolo mode vs regular mode
6. **Image Analysis** - Viewing and analyzing diagrams/screenshots
7. **Code Execution** - Running YouTube transcript API
8. **Meeting Summarization** - Using templates to summarize messy notes
9. **PRD Creation** - Full workflow using company context, templates, examples, and Socratic questioning
10. **Slash Commands Alternative** - Using prompt template files
11. **Planning Mode Alternative** - Simulating planning mode with read-only or explicit prompting
12. **Agents Alternative** - Parallel execution with background terminals
13. **MCPs** - Model Context Protocol setup (Reddit example)

## Key Differences: Codex vs Claude Code

### What Codex Has
- Deep GPT-4 integration
- Strong code execution
- Web search capabilities
- MCP support (similar to Claude Code)
- Better for long-running, well-defined coding tasks

### What Codex Lacks (compared to Claude Code)
- No built-in slash commands → Use prompt template files instead
- No explicit planning mode → Ask it to plan first, or use read-only mode
- No agent system in CLI → Use background terminal workaround
- More aggressive permission prompts → Use --yolo mode

## Usage Examples

### Analyze User Interviews

```bash
codex
> "Please read all three interview files in data/user-interviews/ and tell me:
   1. How many user interviews have we completed?
   2. What sectors were they in?
   3. What are the top 3 common pain points?"
```

### Summarize Meeting Notes

```bash
codex
> "Please summarize data/meeting-notes/meeting-note-1.md according to the template in templates/meeting-notes-summary-template.md"
```

### Create a PRD with Guidance

```bash
codex
> "Using templates/socratic-questioning-prompt.md, help me write a PRD for [feature idea].
   Use templates/prd-template.md as the structure, docs/taskflow-business-info.md for context,
   and docs/example-prds/ for inspiration."
```

## File Structure

```
codex-demo-pg/
├── CODEX.md                          # Main demo script
├── README.md                         # This file
├── youtube-transcript-api-guide.md   # Guide for YouTube API
├── Abilty vs Complexity.png          # Sample diagram
├── data/
│   ├── user-interviews/              # 3 interview transcripts
│   │   ├── interview-healthcare-dr-patel.md
│   │   ├── interview-retail-marcus-thompson.md
│   │   └── interview-finance-jennifer-wu.md
│   └── meeting-notes/                # 3 meeting transcripts
│       ├── meeting-note-1.md
│       ├── meeting-note-2.md
│       └── meeting-note-3.md
├── docs/
│   ├── taskflow-business-info.md     # Company context
│   └── example-prds/                 # 3 example PRDs
│       ├── taskflow-voice-chat-prd.md
│       ├── taskflow-offline-mode-prd.md
│       └── taskflow-smart-templates-prd.md
└── templates/
    ├── meeting-notes-summary-template.md
    ├── prd-template.md
    └── socratic-questioning-prompt.md
```

## Demo Presentation Tips

1. **Preparation:**
   - Install Codex CLI and test all commands beforehand
   - Set up Reddit MCP if demonstrating (optional)
   - Have sample YouTube video URLs ready
   - Review talking points in CODEX.md

2. **Time Allocation:** (30-35 minutes total)
   - Installation & basics: 5-7 minutes
   - File operations & analysis: 8-10 minutes
   - PRD workflow: 10-12 minutes
   - Workarounds (commands, planning, agents): 7-8 minutes
   - Q&A buffer: 5 minutes

3. **Key Moments to Highlight:**
   - Permission prompts vs --yolo mode (Section 4)
   - Socratic questioning for PRD development (Section 8)
   - Workarounds for missing features (Sections 9-11)

## MCP Setup (Optional)

To set up the Reddit MCP used in Section 12:

1. Follow instructions at: https://github.com/Hawstein/mcp-server-reddit
2. Use the example config at `.codex/mcp-config.example.json` (fills in env vars) or run `scripts/setup_mcp_reddit.sh` to place `~/.codex/mcp-config.json` if absent
3. Fill in Reddit API credentials, then restart Codex CLI
4. See `docs/mcp-setup-reddit.md` for details and troubleshooting

## Resources

- **Codex CLI Documentation:** [Add URL when available]
- **OpenAI Platform:** https://platform.openai.com/docs
- **MCP Server Reddit:** https://github.com/Hawstein/mcp-server-reddit
- **TaskFlow Context:** docs/taskflow-business-info.md

## Contributing

This demo repository is designed for the Codex podcast/tutorial. Feel free to adapt the materials for your own presentations.

## License

Materials are provided as-is for educational and demonstration purposes.

---

**Note:** This demo uses a fictional company (TaskFlow) and fictional user data. All examples are for demonstration purposes only.
