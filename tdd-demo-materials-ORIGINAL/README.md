# TDD Demo Materials for AI-Assisted Development

This folder contains everything you need to demonstrate Test-Driven Development (TDD) with AI agents. Point your AI agent (Codex, Claude Code, etc.) at these materials to autonomously implement the macro nutrition feature.

## 📁 Folder Structure

```
tdd-demo-materials/
├── README.md                       # This file
├── IMPLEMENT.md                    # Main implementation prompt (copy to AI)
├── spec/                           # Feature specifications
│   ├── requirements.md             # What to build
│   ├── test-plan.md                # How to test it
│   └── DESIGN_RULES.md             # Design constraints
└── guidelines/                     # Reusable guidelines
    └── TESTING_GUIDELINES.md       # Testing philosophy & best practices
```

## 🚀 Quick Start

### Option 1: Autonomous Implementation (Recommended)

Copy the entire `IMPLEMENT.md` file and paste it into your AI agent:

```bash
# Using Codex CLI
codex

# Then paste the contents of IMPLEMENT.md
```

The AI will:
1. Read all spec files
2. Write failing tests (Red)
3. Implement features (Green)
4. Refactor code (Refactor)
5. Verify in Storybook
6. Provide completion report

### Option 2: Manual Step-by-Step

Follow the TDD workflow manually:

```bash
# Step 1: Read specs
cat spec/requirements.md
cat spec/test-plan.md
cat spec/DESIGN_RULES.md

# Step 2: Write tests first
# Create test files in your project

# Step 3: Run tests (should fail - Red)
npm run test

# Step 4: Implement features
# Write code to make tests pass

# Step 5: Run tests (should pass - Green)
npm run test

# Step 6: Refactor
# Improve code while keeping tests green

# Step 7: Visual verification
npm run storybook
```

## 📚 What's Inside

### 1. IMPLEMENT.md - Main Implementation Prompt

**Purpose**: Single prompt that triggers full autonomous TDD implementation

**Contains**:
- Step-by-step TDD workflow (Red → Green → Refactor)
- Exact commands to run
- Success criteria checklist
- Implementation report template

**Usage**:
```bash
# Copy entire file to clipboard
pbcopy < IMPLEMENT.md

# Paste into AI agent
# AI will autonomously implement the feature
```

### 2. spec/requirements.md - Feature Requirements

**Purpose**: Defines WHAT to build

**Contains**:
- Feature overview (macro nutrition estimation)
- User story
- API integration details (API Ninjas)
- Backend changes (new `/api/calculate-macros` route)
- Frontend changes (RecipeDisplay component)
- Data flow diagram
- Edge cases and error handling
- Success criteria

**Key Sections**:
- Technical Requirements → API routes, data flow
- Performance Considerations → Timeouts, rate limiting
- Edge Cases → Unknown ingredients, network failures
- Success Criteria → How to know when it's done

### 3. spec/test-plan.md - Comprehensive Test Suite

**Purpose**: Defines HOW to verify it works

**Contains**:
- **"How to Think About Testing"** - Mental model & decision process
- Test pyramid (50% unit, 30% component, 15% integration, 5% E2E)
- Specific test cases with rationale
- Example test code
- Mocking strategy
- Coverage goals

**Key Sections**:
- Mental Model → "What Could Go Wrong?" framework
- Deciding Test Layers → When to use unit vs integration vs E2E
- Test Examples → Concrete test code for each category
- Why We Test Each Thing → Rationale, not just what

**Example from test-plan.md**:
```typescript
test('handles missing fiber values gracefully', () => {
  // WHY: API might not return fiber for all ingredients
  // Edge case prevents crashes on incomplete data
})
```

### 4. spec/DESIGN_RULES.md - Design System Constraints

**Purpose**: Defines design system rules AI must follow

**Contains**:
- Component library rules (shadcn/ui only)
- Design tokens (colors, spacing, typography)
- Component patterns (Badge, Tooltip, Card)
- Accessibility requirements (WCAG AA)
- File organization structure
- AI agent instructions

**Key Sections**:
- Component Sources → Priority order (shadcn > Radix > custom)
- Design Tokens → Macro nutrition colors
- Accessibility → WCAG AA requirements
- AI Instructions → "Install component before use"

### 5. guidelines/TESTING_GUIDELINES.md - Testing Best Practices

**Purpose**: Reusable testing philosophy for any feature

**Contains**:
- Mental model: "What Could Go Wrong?"
- 5-step test design process
- Choosing test layers (unit vs integration vs component vs E2E)
- What to test vs what to skip
- Test categories (happy path, edge cases, errors, boundaries)
- Testing checklist
- Mock vs real data guidance
- Common anti-patterns

**Key Sections**:
- The Decision Process → Read requirements → map data flow → identify risks → challenge assumptions
- Test Categories → Happy path, edge cases, errors, formats, boundaries
- What to Test vs Skip → Clear guidelines
- Anti-Patterns → What NOT to do

**This is the "teaching" document** - explains the thinking process behind test selection.

## 🎯 How to Use This Demo

### For Podcast/Tutorial

**Preparation:**
1. Show the spec files (requirements, test-plan, design rules)
2. Explain TDD philosophy (Red-Green-Refactor)
3. Show testing guidelines (how to think about testing)
4. Copy IMPLEMENT.md to AI agent
5. Watch AI autonomously implement the feature

**Talking Points:**
- "This is the spec - it tells the AI WHAT to build"
- "This is the test plan - it tells the AI HOW to verify it works"
- "This is the design rules - it constrains HOW to build it"
- "Notice how the test plan explains WHY we test each thing"
- "The AI reads all these, then implements autonomously"

**Key Demo Moments:**
1. Show test-plan.md "How to Think About Testing" section
2. Copy IMPLEMENT.md into AI
3. AI writes tests first (Red phase)
4. AI implements code (Green phase)
5. AI refactors (Refactor phase)
6. Show passing tests
7. Show Storybook visual verification

### For Live Coding

If you want to code alongside the AI:

**Phase 1: Planning (5-10 min)**
- Review spec files together
- Discuss testing approach
- Map out data flow

**Phase 2: Red (10-15 min)**
- Write unit tests first
- Write integration tests
- Write component tests
- Run tests → all should fail ❌

**Phase 3: Green (15-20 min)**
- Implement utility functions
- Implement API route
- Update existing route
- Run tests → all should pass ✅

**Phase 4: Refactor (5-10 min)**
- Extract constants
- Improve error messages
- Add JSDoc comments
- Run tests → still pass ✅

**Phase 5: Visual (5 min)**
- Start Storybook
- Verify WithMacros story
- Test responsive layout

## 📋 Prerequisites

Before running the implementation:

### 1. Install Dependencies
```bash
cd /path/to/tiktok-recipe-bot
npm install --save-dev vitest @testing-library/react @testing-library/jest-dom @playwright/test
```

### 2. Set Up Environment Variables
```bash
# .env.local
API_NINJAS_KEY=your_api_key_here
GEMINI_API_KEY=your_gemini_key_here
```

### 3. Configure Vitest
```typescript
// vitest.config.ts
import { defineConfig } from 'vitest/config'
import react from '@vitejs/plugin-react'

export default defineConfig({
  plugins: [react()],
  test: {
    environment: 'jsdom',
    globals: true,
    setupFiles: './vitest.setup.ts'
  }
})
```

```typescript
// vitest.setup.ts
import '@testing-library/jest-dom'
```

### 4. Add Test Script
```json
// package.json
{
  "scripts": {
    "test": "vitest"
  }
}
```

## 🎓 Learning Outcomes

After this demo, your audience will understand:

1. **TDD Philosophy**
   - Why write tests first (Red-Green-Refactor)
   - How tests guide implementation
   - How refactoring is safe with tests

2. **Test Design**
   - The "What Could Go Wrong?" mental model
   - How to choose test layers (unit vs integration vs E2E)
   - What to test vs what to skip
   - How to identify edge cases

3. **AI-Assisted Development**
   - How to write specs AI can execute
   - How to guide AI with testing requirements
   - How design rules constrain AI output
   - How to verify AI-generated code

4. **Testing Best Practices**
   - Test behavior, not implementation
   - Keep tests simple and focused
   - Write tests that document intent
   - Use the test pyramid

## 🔍 What Makes This Demo Effective

### 1. Complete Specifications
- Not just "add macro nutrition"
- Detailed API integration, data flow, edge cases
- AI has everything needed to implement

### 2. Testing Rationale
- Not just "write these tests"
- Explains WHY each test exists
- Teaches the thinking process
- AI learns to test like a human

### 3. Design Constraints
- Not just "make it look good"
- Specific component library (shadcn/ui)
- Design tokens defined
- Accessibility requirements

### 4. Autonomous Implementation
- Single prompt triggers full workflow
- No back-and-forth needed
- AI knows when it's "done"
- Clear success criteria

### 5. Real-World Complexity
- External API integration
- Error handling
- Parallel requests
- Graceful degradation

## 📊 Expected Results

**Time to Complete**: 20-30 minutes (AI autonomous implementation)

**Test Count**:
- Unit tests: ~15 tests
- Integration tests: ~8 tests
- Component tests: ~5 tests
- E2E tests: ~1 test
- **Total**: ~30 tests

**Coverage**:
- Unit: 90%+
- Integration: 80%+
- Component: 85%+

**Files Created**:
- `lib/nutrition.ts` (~50 lines)
- `lib/ingredients.ts` (~30 lines)
- `lib/api-client.ts` (~80 lines)
- `lib/constants.ts` (~10 lines)
- `app/api/calculate-macros/route.ts` (~100 lines)
- Test files (~500 lines total)

**Files Modified**:
- `app/api/extract-recipe/route.ts` (~15 lines added)

## 🐛 Troubleshooting

### Tests Fail with "Module not found"
```bash
# Make sure TypeScript paths are configured
# tsconfig.json
{
  "compilerOptions": {
    "paths": {
      "@/*": ["./*"]
    }
  }
}
```

### API Ninjas Rate Limit
```bash
# Free tier: 50 requests/month
# For demo, use mocked responses in tests
# Only use real API for integration tests
```

### Storybook Not Starting
```bash
# Make sure Storybook is installed
npm run build-storybook
npm run storybook
```

## 📝 Customization

### Adapt for Different AI Agents

**For Claude Code:**
- Works as-is, just paste IMPLEMENT.md

**For Codex CLI:**
- Works as-is, just paste IMPLEMENT.md

**For ChatGPT (web):**
- Upload spec files as attachments
- Paste IMPLEMENT.md in chat
- May need to run commands manually

**For GitHub Copilot:**
- Use files as context
- Implement manually with Copilot suggestions

### Adapt for Different Features

1. Copy this folder structure
2. Modify `spec/requirements.md` with new feature
3. Modify `spec/test-plan.md` with new tests
4. Keep `guidelines/TESTING_GUIDELINES.md` as-is (reusable)
5. Modify `IMPLEMENT.md` with new file paths

## 🎬 Demo Script

**Intro (2 min):**
"Today we're building a macro nutrition estimator using TDD with AI agents. Here's the spec..."

**Show Specs (3 min):**
- Open requirements.md
- Open test-plan.md → highlight "How to Think About Testing"
- Open DESIGN_RULES.md

**Explain Testing Philosophy (5 min):**
- "What Could Go Wrong?" framework
- Test pyramid
- Why we test each thing

**Trigger AI (1 min):**
- Copy IMPLEMENT.md
- Paste into Codex
- "Watch the AI work autonomously..."

**AI Works (15-20 min):**
- Red phase: Writing tests
- Green phase: Implementing features
- Refactor phase: Improving code
- Show test output at each phase

**Visual Verification (2 min):**
- Open Storybook
- Show WithMacros story
- Test responsive layout

**Wrap Up (2 min):**
- "All tests pass ✅"
- "Feature works as expected ✅"
- "AI followed TDD principles ✅"

**Total Time**: 30-35 minutes

## 🙏 Credits

This demo structure is based on modern TDD practices and AI-assisted development workflows from 2025.

**Key Concepts:**
- Test-Driven Development (Kent Beck)
- Test Pyramid (Mike Cohn)
- Testing Library (Kent C. Dodds)
- Design Systems (Brad Frost)

---

**Ready to demo? Start with IMPLEMENT.md** 🚀
