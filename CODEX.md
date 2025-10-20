# CODEX CLI Demo Script for Product Managers

This demo script showcases Codex CLI capabilities for product managers, highlighting both similarities and differences compared to Claude Code.

---

## Section 1: Installation

### Talking Points
- Start HERE: https://developers.openai.com/codex/cli/
- Codex CLI is OpenAI's command-line interface for ChatGPT
- Available on npm, easy to install globally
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
- Key commands to know: /model, /new, /compact
- We can already see that the commands in general are more code-related than in Claude Code
- Can switch models mid-session
- Permission model is more aggressive (asks for lots of confirmations)

### Commands
```bash
# Switch models mid-session
/model

# Start a new conversation
/new

# Compact conversation history
/compact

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
# 1. Search for interview files to show what interviews we have
"Tell me what interview files we have in this project"

# 2. Analyze the interviews for pain points
"Please read all three interview files and summarize the top 3 common pain points across all interviews"

# 3. Create a summary document with customer quotes
"Create a new document summarizing the top 3 pain points that includes direct customer quotes from the interviews"
```

---

## Section 3.1: Visualizing Files in Cursor

### Talking Points
- Let's open up the directory in Cursor to actually see the files that were created
- This helps visualize what Codex is doing behind the scenes
- You can see the interview files and the summary document that was just generated

---

## Section 4: Web Search - Claude Code vs Codex Comparison

### Talking Points
- Both Claude Code and Codex can search the web for research
- This is useful for competitive analysis, market research, etc.
- Let's run the same search in both tools to see how they perform
- **KEY DIFFERENCE:** Codex asks for LOTS of permissions (you'll see)

### Commands
```bash
# In Codex: Search the web for comparison
"Search the web to summarize the differences between Claude Code CLI and Codex CLI specifically for product managers. Focus on: features, pricing, ease of use, and best use cases for PMs."

# (Switch to Claude Code and run the same search to compare)
```

### Talking Points (After Permission Prompts)
- Notice how many permission prompts Codex shows?
- This can get really slow if you have to approve every single action
- This is where `--yolo` mode comes in handy
- It's similar to Claude Code's `--dangerously-skip-permissions` flag
- Lets it run without asking for permissions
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

![[Pasted image 20251020113016.png]]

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
"/."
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

Please complete this entire task end-to-end."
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

## Section 13: Design Systems & AI Prototyping

### Talking Points
- AI agents need design system context to generate good UI
- Just a markdown file isn't enough - need proper tooling
- 2025 best practice: Storybook + Design Tokens + Component Libraries
- We'll demonstrate with a real project (TikTok recipe bot)

### 13a: Understanding Design Systems

### Talking Points
- **Design Tokens** = Variables for design decisions (colors, spacing, fonts)
- **Component Library** = Reusable UI components (buttons, cards, badges)
- **Storybook** = Living documentation of your components
- **Component Registry** = Structured spec AI can parse (shadcn/v0 pattern)

### Example Design Tokens
```json
{
  "color": {
    "primary": "#0066FF",
    "macro": {
      "protein": "#4A90E2",
      "carbs": "#F5A623",
      "fat": "#7ED321"
    }
  },
  "space": {
    "sm": "8px",
    "md": "16px",
    "lg": "24px"
  }
}
```

### 13b: Component Libraries You Can Use

### Talking Points
- **[shadcn/ui](https://ui.shadcn.com)** - Copy-paste components, highly customizable
- **[Radix UI](https://www.radix-ui.com)** - Unstyled primitives (accessibility built-in)
- **[Headless UI](https://headlessui.com)** - Tailwind's unstyled components
- These aren't traditional libraries - you copy code into your project
- AI can reference these patterns when generating new components

### Commands
```bash
# Initialize shadcn in your project
npx shadcn@latest init

# Browse available components
"Open https://ui.shadcn.com and show me what components are available"

# Install shadcn components
npx shadcn@latest add card badge tooltip

# Example: Adding tooltip to existing project
npx shadcn@latest add tooltip
# This copies the component code to components/ui/tooltip.tsx
# Now you can import and use it in your components

# See what was added
ls components/ui/
```

### 13b-2: Building Design Systems Incrementally

### Talking Points
- **Modern approach:** Don't build design system upfront
- Start with shadcn as foundation, evolve as you build
- Install components only when you need them
- Add to Storybook as you use them in your project

### Create Design Rules File
```bash
"Create a file called DESIGN_RULES.md with the following content:

# Design System Rules

## Component Sources (in priority order)
1. ONLY use shadcn/ui components
2. If shadcn doesn't have it, use Radix UI primitives
3. Custom components must follow shadcn patterns

## Installation Process
Before using any component:
1. Check if it exists in components/ui/
2. If not, run: npx shadcn@latest add [component]
3. Use it in your feature
4. Add Storybook story documenting your usage

## Storybook Documentation
- Document components as you use them
- Show real usage patterns from your project
- Include variants you actually need
"
```

### Workflow Example
```bash
# Tell AI to follow the rules
"Follow all rules in DESIGN_RULES.md when building features.

Build a RecipeCard component that displays nutrition info:
1. Check what shadcn components exist
2. Install needed components (card, badge, tooltip)
3. Build RecipeCard using those components
4. Generate Storybook story showing the component in use"

# AI will:
# - Check components/ui/ for existing components
# - Install: npx shadcn@latest add card badge tooltip
# - Build RecipeCard.tsx using those components
# - Create RecipeCard.stories.tsx documenting usage
```

### Auto-Generate Storybook Stories
```bash
# After building components, auto-generate stories
"Scan app/components/RecipeCard.tsx and auto-generate a Storybook story that:
1. Shows all props and variants
2. Includes realistic recipe data
3. Documents how tooltip is used for nutrition info"

# Or use automation tool
npx auto-generate-stories app/components/RecipeCard.tsx
```

### Talking Points
- Storybook grows **organically** as you build
- Documents your **actual usage**, not theoretical possibilities
- Over time: catalog of which shadcn components you use + how you customize them
- AI references this growing library when building new features

### 13c: Setting Up Storybook

### Talking Points
- Storybook catalogs your components
- AI can browse Storybook to see what exists
- Shows all variants, states, props
- Can auto-generate stories from existing components

### Commands
```bash
# For a Next.js/React project
"Please set up Storybook for this Next.js project with:
1. Install and configure Storybook for Next.js/React/TypeScript
2. Scan app/components/ and auto-generate stories for existing components
3. Configure Tailwind support
4. Add Storybook AI addon for component documentation
5. Add accessibility addon (a11y)

Show me the Storybook URL when done."

# Start Storybook
npm run storybook
# Opens at http://localhost:6006
```

### 13d: Design Tokens in Practice

### Talking Points
- Tokens ensure consistency
- AI uses tokens instead of hardcoding values
- Change one token, update entire app
- Can export from Figma using Style Dictionary

### Commands
```bash
"Create a design tokens file at styles/tokens.json with:
- Color palette for recipe cards
- Spacing scale
- Typography scale
- Macro nutrition colors (protein/carbs/fat)

Then show me how to use these tokens in Tailwind config."
```

### 13e: Figma to Code (Advanced)

### Talking Points
- **Figma MCP** - New in 2025, AI can read Figma designs directly
- Can extract design specs, spacing, colors automatically
- Generates components matching your Figma designs
- Requires Figma Dev Mode + MCP setup

### Commands
```bash
# With Figma MCP configured
"Using the Figma MCP, read the Badge component design from the shadcn/ui Figma file:
https://www.figma.com/community/file/1203061493325953101

Generate a React component that:
1. Matches the Figma design exactly
2. Uses our design tokens from styles/tokens.json
3. Includes TypeScript props
4. Add Storybook story showing all states"

# Alternative: Use existing shadcn component as starting point
"I want to customize the shadcn tooltip component for recipe nutrition info.
Reference the existing tooltip at components/ui/tooltip.tsx
and create a NutritionTooltip variant that shows macro breakdowns."
```

### 13f: The Design System Workflow

### Talking Points
**Traditional Way:**
1. Designer creates in Figma
2. Developer manually codes component
3. Developer writes Storybook story
4. Repeat for every component

**AI-Assisted Way (2025):**
1. Designer creates in Figma
2. Export design tokens automatically
3. AI generates component from Figma + tokens
4. Auto-generate Storybook story
5. Review and approve

**How AI Uses Your Design System:**
- Reads Storybook to see existing components
- Uses design tokens for styling
- Matches patterns from component registry
- Generates new components that fit your system

### 13g: Managing the Design System

### Talking Points
**When you need a NEW component:**
1. Design it (Figma or manually)
2. Build it using design tokens + existing patterns
3. Add Storybook story
4. Now AI can reference it

**When AI needs something:**
- Check Storybook - does it exist?
- If yes: reuse it
- If no: create it (AI-assisted or manual), add to Storybook

**The loop:**
- Storybook = source of truth
- Design tokens = styling rules
- AI references both when generating code
- System grows over time

### 13h: Example - Adding Macro Feature with Design System

### Talking Points
- Real example: Adding nutrition macros to recipe PDFs
- Shows full design system workflow
- AI generates components matching existing patterns

### Commands
```bash
"I want to add macro nutrition info (protein/carbs/fat) to my recipe display.

Please:
1. Check Storybook for existing nutrition-related components
2. Use design tokens from styles/tokens.json for macro colors
3. Generate a MacroNutritionBadge component that:
   - Takes protein, carbs, fat as props
   - Uses token colors (color.macro.protein, etc.)
   - Matches our existing component patterns
   - Is accessible (WCAG AA)
4. Create Storybook story showing all states
5. Add to component registry

Reference existing components in Storybook to match our design system."
```

### 13i: Visual Regression Testing (Advanced)

### Talking Points
- **Chromatic** - Visual testing for Storybook components
- **Percy** - Visual testing for full pages/PDFs
- AI generates component → tests catch visual regressions
- Prevents AI from breaking existing designs

### Commands
```bash
# Set up Chromatic
npx chromatic --project-token=<your-token>

# Set up Percy
npm install --save-dev @percy/cli @percy/storybook
npx percy storybook http://localhost:6006

# Now when AI changes components, visual tests catch regressions
```

### Talking Points
- Visual regression tests = screenshots of components
- Any AI change is compared to baseline
- Shows before/after diff
- Prevents design system drift

---

## Section 14: Test-Driven Development (TDD) with AI Agents

![[Pasted image 20251020123242.png]]

### Talking Points
- **The Context:** We're building a TikTok recipe bot that extracts recipes from videos
- **The Feature:** Add macro nutrition (calories, protein, carbs, fat, fiber) to recipe display
- **The Challenge:** AI can write code, but how do we know it's correct?
- **The Solution:** TDD = Write tests first, then let AI implement to pass them

### 14a: What is TDD? (Using Our Recipe Bot Example)

### Talking Points
**Our specific challenge:**
- User pastes TikTok URL → AI extracts recipe → We need to add nutrition macros
- Ingredients come in weird formats: "2 cups flour", "salt to taste", "1 lb chicken"
- We need to call USDA API to get nutrition data for each ingredient
- Then sum up all the macros and display them on the recipe card

**The TDD Cycle:**
1. **Red** - Write failing tests first (test the `aggregateMacros` function before it exists)
2. **Green** - AI writes code to pass tests (implements `aggregateMacros`)
3. **Refactor** - AI improves code (tests still pass, so we know nothing broke)

**Why this matters for our recipe bot:**
- Tests catch when AI miscalculates macros (e.g., "2 cups flour" = how many grams?)
- Tests ensure ingredient parsing works ("2 cups flour" → `{amount: 2, unit: 'cups', name: 'flour'}`)
- Tests verify API error handling (what if USDA API is down?)
- AI knows it's done when all tests pass ✅

### 14b: The One-Prompt Approach (Complete Recipe Bot Example)

### Talking Points
**The setup:**
- You already have feature requirements: "Add macro nutrition to recipe display"
- You know the USDA API exists and is free
- You give AI ONE comprehensive prompt with requirements + testing strategy
- AI handles Red-Green-Refactor autonomously
- You just verify the results

**What happens:**
1. AI writes 23 tests first (lib/nutrition.test.ts, lib/api-client.test.ts, route.test.ts, component tests)
2. AI runs tests → all fail ❌ (Red phase - expected!)
3. AI implements the feature → all tests pass ✅ (Green phase)
4. AI refactors code for quality → tests still pass ✅ (Refactor phase)
5. You get a working feature in ~10 minutes

### Commands

```bash
# Navigate to your project
cd /path/to/tiktok-recipe-bot

# The one prompt you need
"I need you to implement a macro nutrition feature for recipe display using TDD.

FEATURE REQUIREMENTS:
- Add macro nutrition (calories, protein, carbs, fat, fiber) to recipe display
- Integrate with USDA FoodData Central API for nutrition data
- Create /api/calculate-macros route that takes ingredients array
- Update RecipeDisplay component to show macro badges
- Handle errors gracefully (continue without macros if API fails)

TESTING APPROACH:
Follow the test pyramid:
- 50% Unit tests (pure functions, calculations)
- 30% Component tests (UI rendering)
- 15% Integration tests (API routes)
- 5% E2E tests (full user flow)

Test these specific things:
1. Nutrition calculation (aggregating macros from multiple ingredients)
2. Ingredient parsing (handle '2 cups flour' format)
3. API client (USDA API calls, retries, error handling)
4. API route (accepts ingredients, returns macros)
5. UI component (displays macros when present, hides when missing)

RED PHASE: Write all tests first
- Unit: lib/nutrition.test.ts, lib/ingredients.test.ts, lib/api-client.test.ts
- Integration: app/api/calculate-macros/route.test.ts
- Component: app/components/RecipeDisplay.test.tsx
- Run tests - they should fail

GREEN PHASE: Implement features to pass tests
- lib/nutrition.ts (aggregateMacros function)
- lib/ingredients.ts (parseIngredient function)
- lib/api-client.ts (fetchNutrition with USDA API)
- app/api/calculate-macros/route.ts (POST endpoint)
- Update app/api/extract-recipe/route.ts to call calculate-macros
- Run tests - they should pass

REFACTOR PHASE: Improve code quality
- Extract magic numbers to constants
- Add JSDoc comments
- Improve error messages
- Run tests - still passing

Show me the test results after each phase."
```

### 14c: Alternative - Step-by-Step Prompts

### Talking Points
**When to use this approach:**
- You're learning TDD and want to see each phase clearly
- You want to review tests before AI implements
- You're working on a complex feature and want checkpoints

**The 3-prompt flow:**
1. **Prompt 1 (Red):** "Write tests for macro nutrition feature" → Review tests, run them (all fail)
2. **Prompt 2 (Green):** "Implement feature to pass tests" → Review implementation, run tests (all pass)
3. **Prompt 3 (Refactor):** "Improve code quality" → Tests still pass, code is cleaner

**For our recipe bot, this lets you:**
- Review the `aggregateMacros` tests before AI writes the function
- Verify tests cover edge cases (empty ingredients, missing fiber, API errors)
- Catch issues early before implementation

### Commands

```bash
# Prompt 1: Write Tests (Red Phase)
"Create a comprehensive test suite for a macro nutrition feature.

FEATURE: Add calories, protein, carbs, fat, fiber to recipe display using USDA API.

Write tests for:
1. lib/nutrition.test.ts - aggregateMacros(responses) function
   - Test: sums calories from multiple ingredients
   - Test: handles empty array (returns zeros)
   - Test: handles missing fiber data

2. lib/ingredients.test.ts - parseIngredient(text) function
   - Test: parses '2 cups flour' into {amount: 2, unit: 'cups', name: 'flour'}
   - Test: handles 'salt to taste' (no quantity)

3. lib/api-client.test.ts - fetchNutrition(ingredient) function
   - Test: calls USDA API correctly
   - Test: retries on network failure
   - Test: handles 429 rate limit

4. app/api/calculate-macros/route.test.ts - POST /api/calculate-macros
   - Test: accepts ingredients array, returns macros
   - Test: handles missing API key (500 error)

5. app/components/RecipeDisplay.test.tsx
   - Test: shows macros when present
   - Test: hides macros when missing

Use Vitest. DO NOT implement functions yet - just write failing tests."

# Run tests to verify Red state
npm run test

# Prompt 2: Implement Features (Green Phase)
"Now implement the macro nutrition feature to make all tests pass.

Reference the test files to understand expected behavior.

Implement:
1. lib/nutrition.ts - aggregateMacros function
2. lib/ingredients.ts - parseIngredient function
3. lib/api-client.ts - fetchNutrition with USDA API
4. app/api/calculate-macros/route.ts - POST endpoint
5. Update RecipeDisplay component to display macros

Use environment variable USDA_API_KEY.
Run tests after implementing - they should all pass."

# Verify tests pass
npm run test

# Prompt 3: Refactor (Refactor Phase)
"Review the implementation and refactor for code quality.

Improvements:
- Extract API endpoint URLs to constants
- Add JSDoc comments to all functions
- Improve error messages (include helpful context)
- Extract reusable utilities

Keep all tests passing while refactoring."
```

### 14d: Verifying the Results (Recipe Bot Demo)

### Talking Points
**AI says tests pass ✅ - but you should verify:**

**Step 1: Check test output**
- Look for "23/23 tests passing"
- Check coverage (should be >80% for critical functions like `aggregateMacros`)
- Verify edge cases were tested (empty ingredients, missing fiber, API errors)

**Step 2: Visual check in Storybook**
- See the RecipeDisplay component with macro badges
- Verify colors match design tokens (protein = blue, carbs = orange, fat = green)
- Check all states (with macros, without macros, loading, error)

**Step 3: Real-world test**
- Paste actual TikTok URL: https://www.tiktok.com/@recipes/video/123456789
- Watch AI extract recipe, fetch nutrition from USDA, calculate macros
- Verify macros look reasonable (Chicken Alfredo ~600 calories makes sense)

### Commands

```bash
# Check test coverage
npm run test -- --coverage
# Look for: lib/nutrition.ts: 95% coverage ✅

# Start Storybook to see visual component
npm run storybook
# Navigate to: Components > RecipeDisplay > WithMacros
# Verify macro badges appear correctly

# Test in actual browser
npm run dev
# Paste TikTok URL, verify macros display correctly

# Check for TypeScript errors
npm run build
# Should complete with no errors
```

### Demo Tip
**Show before/after:**
- Before: Recipe card with no macros
- After: Recipe card with "585 cal | 41g protein | 48g carbs | 25g fat"

### 14e: The Testing Mindset - "What Could Go Wrong?"

### Talking Points
**When explaining tests to AI, think: "What Could Go Wrong?"**

Let's use our **`aggregateMacros`** function as a concrete example:

**What the function does:**
- Takes array of nutrition responses from USDA API
- Sums up all macros (calories, protein, carbs, fat, fiber)
- Returns total macros for the entire recipe

**Test #1: Happy path**
```typescript
// Input: Chicken Alfredo recipe with 3 ingredients
const ingredients = [
  { name: "chicken breast", calories: 165, protein_g: 31, carbs: 0, fat: 3.6 },
  { name: "alfredo sauce", calories: 220, protein_g: 3, carbs: 8, fat: 20 },
  { name: "fettuccine pasta", calories: 200, protein_g: 7, carbs: 40, fat: 1 }
];

// Expected output:
{ calories: 585, protein: 41, carbs: 48, fat: 24.6, fiber: 0 }
```

**Test #2: Empty recipe (edge case)**
```typescript
// What if recipe has no ingredients?
const ingredients = [];
// Should return: { calories: 0, protein: 0, carbs: 0, fat: 0, fiber: 0 }
// NOT crash or return null!
```

**Test #3: Missing fiber data (real-world API quirk)**
```typescript
// USDA API sometimes doesn't include fiber
const ingredients = [
  { name: "chicken", calories: 165, protein_g: 31, carbs: 0, fat: 3.6 } // No fiber_g field!
];
// Should treat missing fiber as 0, not crash
```

**Test #4: Invalid data (AI mistake protection)**
```typescript
// What if AI passes garbage data?
const ingredients = [
  { name: "chicken", calories: "lots", protein_g: null } // Strings/null instead of numbers
];
// Should handle gracefully or throw clear error
```

**Tell AI to test all of these scenarios!**

This is how you protect against AI mistakes - force it to think through edge cases.

### 14f: Benefits of TDD with AI (Recipe Bot Results)

### Talking Points
**Real results from our recipe bot:**

**Without TDD (what could go wrong):**
- AI calculates "2 cups flour" as 2 grams instead of 240 grams → macros wildly wrong
- AI crashes when USDA API returns no fiber data
- You paste a TikTok URL, macros show "NaN" or crash the app
- You're scared to refactor `aggregateMacros` because you don't know if it still works

**With TDD (what actually happened):**
1. ✅ **Tests caught AI's unit conversion bug** - Test failed when "2 cups flour" returned 2 calories instead of 400
2. ✅ **Tests caught missing fiber handling** - Test failed when fiber was undefined, AI fixed it to default to 0
3. ✅ **Tests caught API error handling** - Test showed app crashed when USDA returned 429 rate limit, AI added retry logic
4. ✅ **Confident refactoring** - We switched from API Ninjas to USDA API, all tests still passed → we knew migration worked

**The AI's "finish line":**
- Without tests: "I implemented the feature!" (but does it work? 🤷)
- With tests: "All 23 tests passing ✅" (provably works!)

**Why this matters for PMs:**
- You can ship features faster (tests catch bugs before QA)
- You can refactor/improve code confidently (tests verify nothing broke)
- Tests ARE documentation (show exactly how the feature should behave)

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
