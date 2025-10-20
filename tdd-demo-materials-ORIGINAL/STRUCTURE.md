# TDD Demo Materials - File Structure

```
tdd-demo-materials/
│
├── 📖 QUICK_START.md              ← Start here! One-page quick reference
├── 📚 README.md                   ← Full documentation (how it all works)
├── 📋 STRUCTURE.md                ← This file (directory guide)
│
├── 🚀 IMPLEMENT.md                ← THE MAIN PROMPT (copy to AI agent)
│                                     Everything AI needs to implement the feature
│
├── 📁 spec/                       ← Feature-specific specifications
│   ├── requirements.md               ← WHAT to build (feature details)
│   ├── test-plan.md                  ← HOW to test (with rationale!)
│   └── DESIGN_RULES.md               ← Design system constraints
│
└── 📁 guidelines/                 ← Reusable guidelines (for any feature)
    └── TESTING_GUIDELINES.md         ← Testing philosophy & best practices
```

---

## 📄 File Purposes

### Entry Points

| File | When to Use | Time to Read |
|------|-------------|--------------|
| **QUICK_START.md** | Just want to run the demo | 2 min |
| **README.md** | Want to understand how it works | 10 min |
| **IMPLEMENT.md** | Ready to trigger AI implementation | Copy & paste |

### Specifications (spec/)

| File | Purpose | AI Reads? | Reusable? |
|------|---------|-----------|-----------|
| **requirements.md** | Feature requirements, API details, data flow | ✅ Yes | ❌ Feature-specific |
| **test-plan.md** | Test suite with "WHY we test this" rationale | ✅ Yes | ❌ Feature-specific |
| **DESIGN_RULES.md** | Design system rules, component library, tokens | ✅ Yes | ⚠️ Project-specific |

### Guidelines (guidelines/)

| File | Purpose | AI Reads? | Reusable? |
|------|---------|-----------|-----------|
| **TESTING_GUIDELINES.md** | How to think about testing (any feature) | ✅ Yes | ✅ 100% reusable |

---

## 🎯 How Files Work Together

```
┌─────────────────────┐
│   IMPLEMENT.md      │  ← You paste this into AI
│                     │
│  Instructions for   │
│  autonomous TDD     │
│  implementation     │
└──────────┬──────────┘
           │
           │ AI reads these files ↓
           │
           ├─────────────────────────────────────────────────┐
           │                                                 │
           v                                                 v
┌──────────────────────┐                         ┌─────────────────────────┐
│  spec/               │                         │  guidelines/            │
│  requirements.md     │ ← What to build         │  TESTING_GUIDELINES.md  │ ← How to test
│                      │                         │                         │
│  - Feature overview  │                         │  - Mental models        │
│  - API integration   │                         │  - Test design process  │
│  - Data flow         │                         │  - Best practices       │
│  - Edge cases        │                         │  - Anti-patterns        │
└──────────────────────┘                         └─────────────────────────┘
           │                                                 │
           v                                                 v
┌──────────────────────┐                         ┌─────────────────────────┐
│  spec/test-plan.md   │ ← Test suite           │  spec/DESIGN_RULES.md   │ ← Design constraints
│                      │                         │                         │
│  - "What Could Go    │                         │  - Component library    │
│    Wrong?" examples  │                         │  - Design tokens        │
│  - Test pyramid      │                         │  - Accessibility        │
│  - Specific tests    │                         │  - File organization    │
└──────────────────────┘                         └─────────────────────────┘
           │                                                 │
           └─────────────────────┬───────────────────────────┘
                                 │
                                 v
                     ┌───────────────────────┐
                     │  AI Implementation    │
                     │                       │
                     │  Red → Green → Refactor
                     └───────────────────────┘
```

---

## 🔄 Information Flow

### Phase 1: Reading
```
AI reads IMPLEMENT.md
  → Points to spec/requirements.md (WHAT to build)
  → Points to spec/test-plan.md (HOW to verify)
  → Points to spec/DESIGN_RULES.md (Design constraints)
  → Points to guidelines/TESTING_GUIDELINES.md (Testing philosophy)
```

### Phase 2: Red (Write Tests)
```
AI applies TESTING_GUIDELINES.md principles
  → Uses test-plan.md test cases
  → Follows "What Could Go Wrong?" framework
  → Creates failing tests
```

### Phase 3: Green (Implement)
```
AI implements features per requirements.md
  → Follows DESIGN_RULES.md constraints
  → Makes tests pass
```

### Phase 4: Refactor
```
AI improves code quality
  → Extracts constants
  → Adds documentation
  → Maintains passing tests
```

---

## 📦 What to Copy

### For Autonomous Implementation
```bash
# Copy just this one file
pbcopy < IMPLEMENT.md

# AI will read the rest automatically
```

### For Manual Implementation
```bash
# Read these in order
1. spec/requirements.md        # Understand the feature
2. guidelines/TESTING_GUIDELINES.md  # Learn testing approach
3. spec/test-plan.md           # See specific tests
4. spec/DESIGN_RULES.md        # Understand constraints
```

---

## 🎨 File Categories

### 📘 Documentation (Read First)
- QUICK_START.md - 2-minute overview
- README.md - Complete guide
- STRUCTURE.md - This file

### 🤖 AI Prompts (Copy to AI)
- IMPLEMENT.md - Main autonomous prompt

### 📋 Specifications (AI Reads These)
- spec/requirements.md - Feature details
- spec/test-plan.md - Test suite
- spec/DESIGN_RULES.md - Design system

### 📚 Guidelines (Reusable Knowledge)
- guidelines/TESTING_GUIDELINES.md - Testing philosophy

---

## 🔍 Finding What You Need

**I want to...**

| Goal | File to Read |
|------|--------------|
| Run the demo quickly | QUICK_START.md |
| Understand the whole system | README.md |
| See file relationships | STRUCTURE.md (this file) |
| Trigger AI implementation | IMPLEMENT.md |
| Understand the feature | spec/requirements.md |
| Learn testing approach | guidelines/TESTING_GUIDELINES.md |
| See specific test cases | spec/test-plan.md |
| Understand design system | spec/DESIGN_RULES.md |

---

## 📊 File Sizes

| File | Lines | Purpose |
|------|-------|---------|
| IMPLEMENT.md | ~400 | Autonomous implementation prompt |
| requirements.md | ~200 | Feature specification |
| test-plan.md | ~700 | Test suite with rationale |
| DESIGN_RULES.md | ~400 | Design system rules |
| TESTING_GUIDELINES.md | ~800 | Testing best practices |
| README.md | ~500 | Complete documentation |
| QUICK_START.md | ~150 | Quick reference |

**Total**: ~3,150 lines of comprehensive guidance

---

## 🎯 Usage Patterns

### Pattern 1: Quick Demo (30 min)
```
1. Show QUICK_START.md to audience (2 min)
2. Open spec files in editor (3 min)
3. Copy IMPLEMENT.md to AI (1 min)
4. Watch AI work (20 min)
5. Show results (4 min)
```

### Pattern 2: Teaching Session (60 min)
```
1. Explain README.md (10 min)
2. Walk through TESTING_GUIDELINES.md (15 min)
3. Review spec files together (10 min)
4. Copy IMPLEMENT.md to AI (1 min)
5. Watch AI work and explain each phase (20 min)
6. Q&A (4 min)
```

### Pattern 3: Self-Paced Learning (2 hours)
```
1. Read README.md (15 min)
2. Read TESTING_GUIDELINES.md (30 min)
3. Study test-plan.md examples (20 min)
4. Review requirements.md (10 min)
5. Try IMPLEMENT.md with AI (30 min)
6. Experiment and iterate (15 min)
```

---

## 🔄 Adapting for New Features

To adapt this structure for a new feature:

### Keep As-Is (Reusable)
- ✅ guidelines/TESTING_GUIDELINES.md (100% reusable)
- ✅ README.md structure (adapt examples)
- ✅ QUICK_START.md structure (update paths)

### Modify for Feature
- 🔄 spec/requirements.md (feature-specific)
- 🔄 spec/test-plan.md (feature-specific tests)
- 🔄 IMPLEMENT.md (update file paths, commands)

### Modify for Project
- 🔄 spec/DESIGN_RULES.md (project design system)

---

## 📝 Maintenance

**When to update each file:**

| File | Update When |
|------|-------------|
| TESTING_GUIDELINES.md | New testing patterns emerge |
| DESIGN_RULES.md | Design system changes |
| requirements.md | Feature requirements change |
| test-plan.md | Test approach changes |
| IMPLEMENT.md | New implementation steps needed |
| README.md | Documentation needs clarification |

---

## ✅ Checklist: Is Everything Here?

- [x] Entry point for quick demo (QUICK_START.md)
- [x] Complete documentation (README.md)
- [x] File structure guide (STRUCTURE.md)
- [x] AI implementation prompt (IMPLEMENT.md)
- [x] Feature requirements (spec/requirements.md)
- [x] Test plan with rationale (spec/test-plan.md)
- [x] Design system rules (spec/DESIGN_RULES.md)
- [x] Testing philosophy (guidelines/TESTING_GUIDELINES.md)

**Result**: Complete TDD demo package! 🎉

---

**Next Step**: Open QUICK_START.md and run the demo! 🚀
