# TDD Demo Materials - Complete Package

## ⚠️ API Ninjas Has a Paywall!

The free tier returns `"Only available for premium subscribers"` for calories and protein.

**Recommendation**: Use USDA FoodData Central instead (free, complete data).

---

## 🚀 Quick Start

### Option 1: Direct USDA Implementation (Recommended)

```bash
# 1. Get free USDA API key
open https://fdc.nal.usda.gov/api-key-signup.html

# 2. Copy migration prompt
pbcopy < IMPLEMENT_MIGRATION.md

# 3. Start Codex and paste
codex
```

### Option 2: Two-Part Demo (Show the Problem → Solution)

**Part 1**: Implement with API Ninjas
```bash
pbcopy < IMPLEMENT.md
codex  # Discover it shows 0 for calories/protein
```

**Part 2**: Migrate to USDA
```bash
pbcopy < IMPLEMENT_MIGRATION.md
# Paste in Codex - AI migrates using TDD
```

---

## 📁 What's in This Folder

### Main Implementation Prompts
- **IMPLEMENT_MIGRATION.md** ← **USE THIS** (USDA version)
- **IMPLEMENT.md** ← API Ninjas version (shows problem)

### Migration Docs
- **MIGRATION_SPEC.md** ← Why we're migrating, USDA API details

### Reference Docs
- **QUICK_START.md** ← One-page quick reference
- **README.md** ← Full documentation
- **STRUCTURE.md** ← File organization guide

### Specifications (spec/)
- **spec/requirements.md** ← Feature requirements
- **spec/test-plan.md** ← Test suite with "How to Think About Testing"
- **spec/DESIGN_RULES.md** ← Design system rules

### Guidelines (guidelines/)
- **guidelines/TESTING_GUIDELINES.md** ← Reusable testing philosophy

---

## 🎯 For Your Podcast Demo

1. **Show the specs** (5 min)
   - Open MIGRATION_SPEC.md
   - Highlight the API problem
   - Explain USDA solution

2. **Explain TDD value** (3 min)
   - "Tests guide the migration"
   - "Only change API client, everything else unchanged"

3. **Trigger AI** (1 min)
   - Copy IMPLEMENT_MIGRATION.md to Codex

4. **Watch AI work** (20 min)
   - Red: Update tests
   - Green: Implement USDA
   - Refactor: Clean up code

5. **Show results** (2 min)
   - All tests pass ✅
   - Real nutrition data (not 0!)

---

## 📦 What to Copy to Your Working Project

Just copy this entire folder to your tiktok-recipe-bot directory:

```bash
cp -r /Users/carl/codex-demo-pm/tdd-demo-materials-ORIGINAL /path/to/tiktok-recipe-bot/tdd-demo-materials
cd /path/to/tiktok-recipe-bot
```

Then use IMPLEMENT_MIGRATION.md with Codex!

---

**Ready? Open QUICK_START.md for a one-page guide!**
