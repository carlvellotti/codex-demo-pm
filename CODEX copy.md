# CODEX CLI Demo Script for Product Managers

This demo script showcases Codex CLI capabilities for product managers, highlighting both similarities and differences compared to Claude Code.

---

## Section 1: Installation

### Talking Points
- Codex CLI is OpenAI's command-line interface for ChatGPT
- Available on npm, easy to install globally
- Works with GPT-4 and GPT-4-Turbo models
- Different from Claude Code in permission model and agent architecture

### Commands
```bash
# Install Codex CLI globally
npm install -g openai-codex-cli

# Verify installation
codex --version

# Start Codex session
codex
```

---

## Section 2: Helpful Commands & Models

### Talking Points
- Codex has different command structure than Claude Code
- Supports GPT-4, GPT-4-Turbo, and GPT-3.5-Turbo models
- Can switch models mid-session
- Permission model is more aggressive (asks for lots of confirmations)

### Commands
```bash
# View available models
codex --list-models

# Start with specific model
codex --model gpt-4-turbo

# View help
codex --help

# Clear conversation history
codex --clear

# Exit Codex
exit
```

---

## Section 3: Search and Read Files - User Interview Analysis

### Talking Points
- Like Claude Code, Codex can search and read files in your project
- Useful for analyzing user research and extracting insights
- We have 3 user interview files from different sectors
- Let's analyze them to find common patterns and pain points

### Commands
```bash
# Search for interview files
find . -name "*interview*"

# Ask Codex to analyze the interviews
"Please read all three interview files in data/user-interviews/ and tell me:
1. How many user interviews have we completed?
2. What sectors were they in?
3. What are the top 3 common pain points across all interviews?"

# Follow-up question
"Which sector seems to have the most urgent need for our product improvements?"
```

---

## Section 4: Web Search - Claude Code vs Codex Comparison

### Talking Points
- Both Claude Code and Codex can search the web for research
- This is useful for competitive analysis, market research, etc.
- Let's use it to compare the two tools from a PM perspective
- **KEY DIFFERENCE:** Codex asks for LOTS of permissions (you'll see)

### Commands
```bash
# Search the web for comparison
"Search the web to summarize the differences between Claude Code CLI and Codex CLI specifically for product managers. Focus on: features, pricing, ease of use, and best use cases for PMs."
```

### Talking Points (After Permission Prompts)
- Notice how many permission prompts Codex shows?
- This is where `--yolo` mode comes in handy
- It's similar to Claude Code's `--dangerously-skip-permissions` flag
- Use with caution! Only in trusted environments

### Commands
```bash
# Exit current session
exit

# Restart with --yolo mode (skips most permission prompts)
codex --yolo

# Same search, much faster
"Search the web to summarize the differences between Claude Code CLI and Codex CLI for product managers."
```

---

## Section 5: View Images

### Talking Points
- Codex can view and analyze images, screenshots, diagrams
- Useful for reviewing mockups, analyzing competitor UIs, etc.
- Works with common formats: PNG, JPG, PDF

### Commands
```bash
# View and analyze an image (if you have one in the repo)
"Please analyze the image Abilty vs Complexity.png and tell me what insights this diagram provides for product managers."
```

---

## Section 6: Run Code - YouTube Transcript API

### Talking Points
- Codex can execute code and run scripts
- We'll use the YouTube Transcript API to download video transcripts
- Reference the guide we have: youtube-transcript-api-guide.md
- This is useful for analyzing competitor videos, user testimonials, etc.

### Commands
```bash
# Install the required package
pip install youtube-transcript-api

# Ask Codex to create and run the script
"Use the youtube-transcript-api package to get the transcript for this video: https://www.youtube.com/watch?v=4nthc76rSl8

Please reference the guide in youtube-transcript-api-guide.md if it exists, and save the transcript as a .md file with proper formatting."
```

---

## Section 7: Summarize Meeting Notes According to Template

### Talking Points
- We have 3 messy meeting note files that need summarizing
- We also have a meeting notes summary template
- This demonstrates file-based workflows for PMs
- Codex can read multiple files and apply templates

### Commands
```bash
# List meeting notes
ls data/meeting-notes/

# Summarize one meeting
"Please read data/meeting-notes/meeting-note-1.md and summarize it according to the template in templates/meeting-notes-summary-template.md. Focus on extracting key decisions, action items, and risks."

# Summarize all three
"Please summarize all 3 meeting note files in data/meeting-notes/ using the template in templates/meeting-notes-summary-template.md. Create a separate summary for each meeting."
```

---

## Section 8: PRD Creation Workflow

### Talking Points
- This is where Codex really shines for PMs
- We'll use multiple files together: company context, template, examples, Socratic prompts
- Demonstrates how to structure PM workflows with AI assistance

### 8a: Show Company Context

### Commands
```bash
# Review company info
"Please read docs/taskflow-business-info.md and give me a 3-sentence summary of TaskFlow's business."
```

### 8b: Socratic Questioning Method

### Talking Points
- We have a Socratic questioning prompt that helps PMs think through PRDs
- It asks 3 questions with multiple choice options
- The AI dynamically generates questions based on your answers

### Commands
```bash
"Please read templates/socratic-questioning-prompt.md and use that method to help me think through a PRD for a voice chat with your todo list feature.

I want to explore adding a conversational AI interface where users can talk to their task list naturally, like ChatGPT but for task management. Follow the Socratic method in the prompt file."
```

### 8c: Review PRD Template

### Commands
```bash
"Show me the structure of our PRD template in templates/prd-template.md. What are the main sections?"
```

### 8d: Review Example PRDs

### Commands
```bash
"Please review the 3 example PRDs in docs/example-prds/ and tell me:
1. What features they cover
2. What writing style and level of detail is used
3. What makes them good examples"
```

### 8e: Create PRD

### Talking Points
- Now we'll ask Codex to write a complete PRD
- Using the template, company data, Socratic questioning, and examples
- This is the full workflow a PM might use

### Commands
```bash
"Please help me write a PRD for a 'Smart Dependency Mapping' feature for TaskFlow based on:
- The PRD template in templates/prd-template.md
- TaskFlow company context in docs/taskflow-business-info.md
- Use templates/socratic-questioning-prompt.md to ask me 3 clarifying questions first (with multiple choice options)
- Use the PRDs in docs/example-prds/ as inspiration for tone and detail level

The feature idea: Automatically detect dependencies between tasks based on descriptions and due dates, visualize them, and warn users about conflicts.

After asking your Socratic questions and getting my answers, write the complete PRD."
```

---

## Section 9: Slash Commands Alternative

### Talking Points
- **KEY DIFFERENCE:** Codex does NOT have slash commands like Claude Code
- But you can achieve similar functionality using prompt template files
- We already demonstrated this with the meeting notes template
- Let's create a reusable "prompt file" for meeting summarization

### Commands
```bash
# Create a prompt file that acts like a slash command
"Please create a file called 'prompts/summarize-meeting.txt' that contains a reusable prompt template for summarizing meeting notes. It should instruct you to:
1. Read the meeting notes file provided
2. Apply our summary template
3. Extract key decisions, action items, and risks
4. Output in our standard format"

# Use it like a slash command
"Read the prompt in prompts/summarize-meeting.txt and apply it to data/meeting-notes/meeting-note-2.md"
```

### Talking Points
- Not as elegant as Claude Code's /commands
- But functionally very similar
- You can build a library of these prompt files

---

## Section 10: Planning Mode Alternative

### Talking Points
- **KEY DIFFERENCE:** Codex does NOT have explicit "planning mode" like Claude Code
- Claude Code has a dedicated mode where it plans before executing
- In Codex, you can use read-only mode to simulate this
- Or just explicitly ask Codex to plan first before executing

### Commands
```bash
# Approach 1: Explicitly ask for planning
"I want to refactor the meeting notes structure. Before making any changes, please:
1. Read all meeting notes
2. Propose a new file structure
3. List all changes you would make
4. Wait for my approval

Do NOT make any changes yet. Just plan."

# After reviewing the plan
"Approved. Please execute the plan."

# Approach 2: Use read-only mode (if available in your Codex version)
codex --read-only

"Help me plan a refactoring of the meeting notes structure."
```

### Talking Points
- Not as seamless as Claude Code's built-in planning mode
- But achieves similar result with explicit instructions
- Shows the importance of prompting style with Codex

---

## Section 11: Agents Alternative (Background Execution)

### Talking Points
- **KEY DIFFERENCE:** Codex CLI does NOT have Claude Code's agent system
- Claude Code can spawn specialized agents for parallel work
- Codex Cloud has agents, but they can't search web and have limitations
- Workaround: Spawn multiple Codex CLI instances in background terminals
- This is janky but functional for parallel tasks

### Commands
```bash
# Example: Find YouTube videos and summarize them in parallel
"I want to find 3 recent videos about Codex CLI on YouTube, then create summaries of each video in parallel. Here's the approach:

1. First, search YouTube for 'Codex CLI tutorial' and give me 3 video URLs
2. Then write a script that:
   - Opens 3 background terminal sessions
   - Each runs Codex in non-interactive mode with --yolo
   - Each downloads one video transcript
   - Each creates a summary
3. Combine all summaries into one report

Can you write the orchestration script for this?"
```

### Talking Points
- This is the "exec mode" approach mentioned in the outline
- Much more manual than Claude Code's agents
- Requires you to manage the parallelization yourself
- But it works for scenarios where you need parallel execution

### Alternative Approach
```bash
# Manual parallel execution (open 3 terminals)

# Terminal 1:
echo "Get transcript and summarize: VIDEO_URL_1" | codex --yolo --non-interactive > summary1.md

# Terminal 2:
echo "Get transcript and summarize: VIDEO_URL_2" | codex --yolo --non-interactive > summary2.md

# Terminal 3:
echo "Get transcript and summarize: VIDEO_URL_3" | codex --yolo --non-interactive > summary3.md

# Then combine them
"Please read summary1.md, summary2.md, and summary3.md and create a combined report comparing the 3 Codex CLI tutorials."
```

---

## Section 12: MCPs (Model Context Protocol)

### Talking Points
- MCP support in Codex works similarly to Claude Code
- MCPs let you connect to external services (Slack, Reddit, Coda, etc.)
- Configuration is similar: JSON config file
- We have Reddit MCP set up as an example

### Commands
```bash
# Note: MCP setup requires configuration outside of this demo
# The following commands assume Reddit MCP is configured

# Use Reddit MCP to research
"Using the Reddit MCP, please:
1. Get the top 10 posts from r/ProductManagement
2. Summarize the main topics people are discussing
3. Identify any mentions of AI tools or task management"

# Another example
"Search Reddit's r/SaaS subreddit for posts about task management tools. What are people saying about the competition?"
```

### Talking Points
- MCP setup instructions: https://github.com/Hawstein/mcp-server-reddit
- Once configured, works just like Claude Code
- You can set up MCPs for Todoist, Coda, Notion, etc.
- Configuration is in `~/.codex/mcp-config.json` (example path)

---

## Summary: Codex vs Claude Code for PMs

### Codex Advantages
- Deeper integration with OpenAI's GPT models
- Strong code execution capabilities
- Good for long-running, complex coding tasks
- Stays on rails better for well-defined tasks

### Codex Limitations (vs Claude Code)
- No built-in slash commands (use prompt files instead)
- No explicit planning mode (ask it to plan first)
- No agent system in CLI (use background exec workaround)
- More aggressive permission model (use --yolo carefully)
- Requires more explicit prompting

### Best Use Cases for PMs
- Document analysis and synthesis
- PRD creation with templates
- Research and competitive analysis (with web search)
- Meeting note summarization
- Task automation with scripts

### When to Use Claude Code Instead
- When you need parallel agents
- When you want built-in planning mode
- When you prefer interactive slash commands
- When you need more autonomous operation

---

## Additional Resources

- Codex CLI Documentation: [Add URL]
- OpenAI API Documentation: https://platform.openai.com/docs
- MCP Server Reddit: https://github.com/Hawstein/mcp-server-reddit
- TaskFlow Context: docs/taskflow-business-info.md

---

## Notes for Demo Presenter

1. **Preparation:**
   - Install Codex CLI beforehand
   - Set up Reddit MCP if demonstrating
   - Test all commands before demo
   - Have YouTube video URLs ready

2. **Time Management:**
   - Sections 1-4: 8-10 minutes
   - Sections 5-8: 12-15 minutes
   - Sections 9-12: 10-12 minutes
   - Q&A buffer: 5 minutes

3. **Key Demo Moments:**
   - Permission prompts vs --yolo mode (Section 4)
   - Socratic questioning for PRD (Section 8)
   - Agent workaround explanation (Section 11)

4. **Talking Points to Emphasize:**
   - Codex is powerful but requires more explicit prompting
   - Workarounds exist for missing features (slash commands, agents, planning)
   - MCP support is a strong shared feature
   - Both tools have their place in PM workflows
