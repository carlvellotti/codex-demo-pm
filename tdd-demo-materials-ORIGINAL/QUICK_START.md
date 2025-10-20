# Quick Start: TDD Demo with AI

## ⚠️ IMPORTANT: Choose Your API

**API Ninjas has a paywall!** Free tier returns `"Only available for premium subscribers"` for calories/protein.

### Recommended: Use USDA FoodData Central
✅ Free, complete data, 1000 requests/hour

```bash
# Get free API key (instant, no credit card)
open https://fdc.nal.usda.gov/api-key-signup.html

# Copy migration prompt
pbcopy < IMPLEMENT_MIGRATION.md

# Start Codex and paste
codex
```

### Alternative: Two-Part Demo (Problem → Solution)
Show "oops, need to pivot" story:

**Part 1:** Implement with API Ninjas (shows 0 for calories/protein)
```bash
pbcopy < IMPLEMENT.md
codex  # Paste and run
```

**Part 2:** Discover problem, migrate to USDA using TDD
```bash
pbcopy < IMPLEMENT_MIGRATION.md
# Paste in same Codex session
# AI migrates in ~20 min with full test coverage
```

---

## What the AI Will Do

1. ✅ Read all spec files
2. ✅ Write failing tests (Red)
3. ✅ Implement code (Green)
4. ✅ Refactor (Refactor)
5. ✅ Report results

---

## 📁 What's in This Folder?

| File | Purpose | Use When |
|------|---------|----------|
| **IMPLEMENT.md** | Initial implementation (API Ninjas) | Two-part demo only |
| **IMPLEMENT_MIGRATION.md** | USDA migration prompt | **RECOMMENDED - Use this!** |
| **MIGRATION_SPEC.md** | Migration rationale | Understanding the pivot |
| **README.md** | Full documentation | Learning how it works |
| **spec/requirements.md** | What to build | Understanding feature |
| **spec/test-plan.md** | How to test | Learning testing approach |
| **spec/DESIGN_RULES.md** | Design constraints | Understanding design system |
| **guidelines/TESTING_GUIDELINES.md** | Testing philosophy | Learning to write tests |

---

## 🎯 For Podcast Demo

### Setup (5 min before demo)
```bash
# 1. Navigate to project
cd /path/to/tiktok-recipe-bot

# 2. Install test dependencies
npm install --save-dev vitest @testing-library/react @testing-library/jest-dom

# 3. Set USDA API key (get from https://fdc.nal.usda.gov/api-key-signup.html)
echo "USDA_API_KEY=your_key_here" >> .env.local

# 4. Open Codex in new terminal
codex
```

### Demo Flow (30 min)

**Recommended: USDA Migration Demo**
1. **Show specs** (5 min) - Open MIGRATION_SPEC.md, test-plan.md
2. **Explain problem** (2 min) - "API Ninjas paywalls data, need to pivot to USDA"
3. **Explain TDD value** (3 min) - "Tests guide the migration"
4. **Trigger AI** (1 min) - Paste IMPLEMENT_MIGRATION.md into Codex
5. **Watch AI work** (15 min) - Red → Green → Refactor
6. **Verify results** (2 min) - Show real data (not 0!), passing tests
7. **Wrap up** (2 min) - "TDD enabled confident migration in 20 min"

**Alternative: Two-Part Demo (40 min)**
Same as above, but start with IMPLEMENT.md first (API Ninjas), discover problem, then migrate

---

## 📋 Prerequisites Checklist

Before running the demo:
- [ ] tiktok-recipe-bot project exists
- [ ] Node.js 16+ installed
- [ ] **USDA_API_KEY** in .env.local (get from https://fdc.nal.usda.gov/api-key-signup.html)
- [ ] GEMINI_API_KEY in .env.local
- [ ] Vitest installed (`npm install --save-dev vitest`)
- [ ] Storybook working (`npm run storybook`)
- [ ] Codex CLI installed (`npm install -g openai-codex-cli`)

---

## 🎬 30-Second Pitch

> "We've created a complete TDD workflow for AI agents. Instead of saying 'add macros to this recipe', we give the AI:
> 1. A spec (what to build)
> 2. A test plan (how to verify it)
> 3. Design rules (constraints to follow)
> 4. Testing guidelines (how to think about testing)
>
> Then we trigger autonomous implementation with one prompt. The AI writes tests first, implements code, refactors, and reports results. All following TDD best practices."

---

## 🐛 Quick Troubleshooting

**AI doesn't read spec files?**
- Ensure files are in current working directory
- Try: "Read spec/requirements.md, spec/test-plan.md, and spec/DESIGN_RULES.md first"

**Tests fail to run?**
- Check Vitest is installed: `npm list vitest`
- Check vitest.config.ts exists
- Run: `npm run test -- --reporter=verbose`

**USDA API errors?**
- Verify USDA_API_KEY is set: `echo $USDA_API_KEY`
- Check .env.local file exists
- Free tier: 1000 requests/hour (use mocks in tests for speed)

**Storybook doesn't show macros?**
- Verify RecipeDisplay.stories.tsx has WithMacros variant
- Check story args include `macros` field
- Restart Storybook: `npm run storybook`

---

## 💡 Key Talking Points

**Why TDD with AI?**
- Prevents AI hallucination (tests catch bugs)
- Clear success criteria (AI knows when done)
- Living documentation (tests explain code)
- Confident refactoring (tests prevent regressions)

**Why these specific tests?**
- "What Could Go Wrong?" framework
- Map data flow → identify risks
- Challenge assumptions → write tests

**Why separate guidelines?**
- Testing guidelines are reusable
- Design rules are project-specific
- Spec is feature-specific
- Separation enables scaling

---

## 📊 What to Expect

**Timeline:**
- Reading specs: 2 min
- Red phase (writing tests): 8 min
- Green phase (implementing): 10 min
- Refactor phase: 3 min
- Visual verification: 2 min
- **Total: ~25 min**

**Output:**
- ~30 tests created
- ~250 lines of implementation code
- ~500 lines of test code
- 90%+ test coverage
- All tests passing ✅

---

## 🎓 Learning Goals

After this demo, your audience understands:
- How to write specs AI can execute
- How to design test suites systematically
- How TDD works with AI agents
- How design systems constrain AI output
- How to verify AI-generated code

---

## 📞 Need Help?

See full documentation in README.md

---

**Ready? Copy IMPLEMENT_MIGRATION.md and let's go!** 🚀

(Or use IMPLEMENT.md first if doing two-part demo)
