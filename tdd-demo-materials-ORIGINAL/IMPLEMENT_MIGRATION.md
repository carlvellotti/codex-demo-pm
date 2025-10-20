# Implementation Prompt: Migrate to USDA FoodData Central API

**Copy and paste this entire document into Codex to trigger autonomous migration.**

---

## Context

We implemented macro nutrition estimation using API Ninjas, but discovered their free tier paywalls critical fields (calories, protein). We need to migrate to USDA FoodData Central API, which provides complete free nutrition data.

**Current state**: Implementation works, but returns 0 for calories/protein
**Goal**: Migrate to USDA API using TDD approach (Red-Green-Refactor)

---

## Instructions for AI Agent

### 📋 Read These Files First

1. **MIGRATION_SPEC.md** - Full migration specification
2. **spec/test-plan.md** - Original test philosophy (still applies!)
3. **guidelines/TESTING_GUIDELINES.md** - Testing best practices

### 🎯 Migration Overview

**What changes:**
- `lib/api-client.ts` - New USDA API implementation
- `lib/api-client.test.ts` - Update mocks for USDA
- `app/api/calculate-macros/route.ts` - Change env var from `API_NINJAS_KEY` to `USDA_API_KEY`

**What stays the same:**
- `lib/nutrition.ts` - No changes (aggregation logic unchanged)
- `lib/ingredients.ts` - No changes (normalization unchanged)
- `app/components/RecipeDisplay.tsx` - No changes
- All component tests - No changes

**This demonstrates**: Good architecture = isolated changes!

---

## 🔴 Phase 1: Red - Update Tests First

### 1.1 Update API Client Tests

**File**: `lib/api-client.test.ts`

Update mocks to reflect USDA API format:

```typescript
// USDA search response format
const mockUSDAResponse = {
  totalHits: 1,
  currentPage: 1,
  totalPages: 1,
  foods: [{
    fdcId: 171477,
    description: "Chicken, broilers or fryers, breast, meat only, raw",
    dataType: "SR Legacy",
    foodNutrients: [
      {
        nutrientId: 1008,
        nutrientName: "Energy",
        nutrientNumber: "208",
        unitName: "kcal",
        value: 120
      },
      {
        nutrientId: 1003,
        nutrientName: "Protein",
        nutrientNumber: "203",
        unitName: "g",
        value: 22.5
      },
      {
        nutrientId: 1005,
        nutrientName: "Carbohydrate, by difference",
        nutrientNumber: "205",
        unitName: "g",
        value: 0
      },
      {
        nutrientId: 1004,
        nutrientName: "Total lipid (fat)",
        nutrientNumber: "204",
        unitName: "g",
        value: 2.6
      },
      {
        nutrientId: 1079,
        nutrientName: "Fiber, total dietary",
        nutrientNumber: "291",
        unitName: "g",
        value: 0
      }
    ]
  }]
};
```

**Update test cases:**
```typescript
test('fetches nutrition from USDA API', async () => {
  // Mock USDA search endpoint
  global.fetch = vi.fn().mockResolvedValue({
    ok: true,
    json: async () => mockUSDAResponse
  });

  const result = await fetchNutrition('chicken breast');

  // Verify correct endpoint called
  expect(fetch).toHaveBeenCalledWith(
    expect.stringContaining('api.nal.usda.gov/fdc/v1/foods/search'),
    expect.any(Object)
  );

  // Verify response transformed correctly
  expect(result).toEqual({
    name: "Chicken, broilers or fryers, breast, meat only, raw",
    calories: 120,
    protein_g: 22.5,
    carbohydrates_total_g: 0,
    fat_total_g: 2.6,
    fiber_g: 0,
    serving_size_g: 100
  });
});

test('handles unknown ingredient (no search results)', async () => {
  global.fetch = vi.fn().mockResolvedValue({
    ok: true,
    json: async () => ({ foods: [] })
  });

  const result = await fetchNutrition('xyzabc123notreal');
  expect(result).toBeNull();
});

test('handles missing nutrient data gracefully', async () => {
  const partialData = {
    foods: [{
      fdcId: 12345,
      description: "Partial food",
      foodNutrients: [
        { nutrientId: 1008, value: 100 } // Only calories
      ]
    }]
  };

  global.fetch = vi.fn().mockResolvedValue({
    ok: true,
    json: async () => partialData
  });

  const result = await fetchNutrition('partial food');

  expect(result?.calories).toBe(100);
  expect(result?.protein_g).toBe(0); // Defaults to 0
  expect(result?.carbohydrates_total_g).toBe(0);
  expect(result?.fat_total_g).toBe(0);
  expect(result?.fiber_g).toBe(0);
});
```

**Run tests to verify Red state:**
```bash
npm run test lib/api-client.test.ts
```

Tests should fail ❌ (still using API Ninjas implementation)

---

## 🟢 Phase 2: Green - Implement USDA Client

### 2.1 Update lib/api-client.ts

Replace with USDA implementation:

```typescript
import type { NutritionResponse } from './types';

const API_ENDPOINT = 'https://api.nal.usda.gov/fdc/v1/foods/search';
const REQUEST_TIMEOUT_MS = 10_000;
const MAX_RETRIES = 3;

/** Error thrown when required API configuration is missing. */
class ConfigurationError extends Error {
  constructor(message: string) {
    super(message);
    this.name = 'ConfigurationError';
  }
}

/** Error surface for USDA API 429 responses. */
class RateLimitError extends Error {
  retryAfter?: number;

  constructor(message: string, retryAfter?: number) {
    super(message);
    this.name = 'RateLimitError';
    this.retryAfter = retryAfter;
  }
}

/** Error thrown when the upstream API exceeds the allowed timeout. */
class TimeoutError extends Error {
  constructor(message: string) {
    super(message);
    this.name = 'TimeoutError';
  }
}

/**
 * USDA nutrient IDs for macro nutrition.
 * @see https://fdc.nal.usda.gov/api-guide.html
 */
const NUTRIENT_IDS = {
  CALORIES: 1008,      // Energy (kcal)
  PROTEIN: 1003,       // Protein (g)
  CARBOHYDRATES: 1005, // Carbohydrate, by difference (g)
  FAT: 1004,          // Total lipid (fat) (g)
  FIBER: 1079,        // Fiber, total dietary (g)
} as const;

/**
 * Retrieve macro nutrition data for a single ingredient via USDA FoodData Central.
 *
 * @param ingredient - Ingredient description (e.g., "chicken breast", "2 cups flour").
 * @returns The nutrition data from the top search result, or {@code null} when the ingredient is unknown.
 * @throws ConfigurationError when the API key is missing.
 * @throws RateLimitError when USDA API responds with HTTP 429.
 * @throws TimeoutError when the request exceeds the timeout window.
 */
export async function fetchNutrition(ingredient: string): Promise<NutritionResponse | null> {
  const apiKey = process.env.USDA_API_KEY;

  if (!apiKey || apiKey === 'undefined') {
    throw new ConfigurationError(
      'USDA_API_KEY is not configured. Get a free key at https://fdc.nal.usda.gov/api-key-signup.html'
    );
  }

  const query = ingredient.trim();
  if (!query) {
    return null;
  }

  let attempt = 0;
  let lastError: unknown;

  while (attempt < MAX_RETRIES) {
    attempt += 1;
    const controller = new AbortController();
    const timeoutId = setTimeout(() => controller.abort(), REQUEST_TIMEOUT_MS);

    try {
      // Search for food in USDA database
      const searchParams = new URLSearchParams({
        query,
        api_key: apiKey,
        pageSize: '1', // Only need top result
        dataType: 'Foundation,SR Legacy', // High-quality data sources
      });

      const response = await fetch(`${API_ENDPOINT}?${searchParams.toString()}`, {
        signal: controller.signal,
      });

      clearTimeout(timeoutId);

      if (response.status === 429) {
        const retryAfterHeader = response.headers.get('Retry-After');
        const retryAfter = retryAfterHeader ? Number.parseInt(retryAfterHeader, 10) : undefined;
        throw new RateLimitError(
          'USDA API rate limit exceeded (1000 requests/hour)',
          Number.isNaN(retryAfter) ? undefined : retryAfter
        );
      }

      if (!response.ok) {
        throw new Error(`USDA API responded with status ${response.status}`);
      }

      const payload = await response.json();

      if (!payload.foods || payload.foods.length === 0) {
        // Unknown ingredient - no search results
        return null;
      }

      // Extract nutrients from top search result
      const food = payload.foods[0];
      const nutrients = food.foodNutrients || [];

      // Helper to find nutrient by ID
      const findNutrient = (nutrientId: number): number => {
        const nutrient = nutrients.find((n: any) => n.nutrientId === nutrientId);
        return nutrient?.value ?? 0;
      };

      return {
        name: food.description || ingredient,
        calories: findNutrient(NUTRIENT_IDS.CALORIES),
        protein_g: findNutrient(NUTRIENT_IDS.PROTEIN),
        carbohydrates_total_g: findNutrient(NUTRIENT_IDS.CARBOHYDRATES),
        fat_total_g: findNutrient(NUTRIENT_IDS.FAT),
        fiber_g: findNutrient(NUTRIENT_IDS.FIBER),
        serving_size_g: 100, // USDA uses 100g standard serving
      };
    } catch (error) {
      clearTimeout(timeoutId);

      if (error instanceof RateLimitError) {
        throw error;
      }

      if ((error as Error).name === 'AbortError') {
        throw new TimeoutError('USDA nutrition request timed out');
      }

      lastError = error;
      if (attempt >= MAX_RETRIES) {
        throw error instanceof Error ? error : new Error('Failed to fetch nutrition data from USDA');
      }
    }
  }

  throw lastError instanceof Error ? lastError : new Error('Failed to fetch nutrition data from USDA');
}

export { ConfigurationError, RateLimitError, TimeoutError };
```

**Run tests:**
```bash
npm run test lib/api-client.test.ts
```

Tests should pass ✅

### 2.2 Update Route Environment Variable

**File**: `app/api/calculate-macros/route.ts`

Update lines 28-34:

```typescript
// Before:
const apiKey = process.env.API_NINJAS_KEY;
if (!apiKey || apiKey === 'undefined') {
  return NextResponse.json(
    { error: 'API_NINJAS_KEY is not configured' },
    { status: 500 },
  );
}

// After:
const apiKey = process.env.USDA_API_KEY;
if (!apiKey || apiKey === 'undefined') {
  return NextResponse.json(
    { error: 'USDA_API_KEY is not configured. Get a free key at https://fdc.nal.usda.gov/api-key-signup.html' },
    { status: 500 },
  );
}
```

**Run all tests:**
```bash
npm run test
```

All tests should pass ✅

---

## ♻️ Phase 3: Refactor

Code is already clean, but verify:

### 3.1 Constants Extracted
- [x] `NUTRIENT_IDS` - USDA nutrient ID mappings
- [x] `API_ENDPOINT` - USDA base URL
- [x] `REQUEST_TIMEOUT_MS` - Timeout value
- [x] `MAX_RETRIES` - Retry count

### 3.2 Error Messages Informative
- [x] ConfigurationError includes sign-up URL
- [x] RateLimitError includes rate limit info (1000/hour)
- [x] TimeoutError mentions USDA

### 3.3 JSDoc Comments
- [x] Function has comprehensive JSDoc
- [x] Nutrient IDs have link to API guide
- [x] Types are properly documented

**Run tests after refactoring:**
```bash
npm run test
```

All tests should still pass ✅

---

## 📊 Phase 4: Visual Verification

### 4.1 Update Environment Variable
```bash
# .env.local
# Remove or comment out:
# API_NINJAS_KEY=xxx

# Add:
USDA_API_KEY=your_usda_key_here
```

Get key from: https://fdc.nal.usda.gov/api-key-signup.html (free, instant)

### 4.2 Start Development Server
```bash
npm run dev
```

### 4.3 Test in Browser
1. Navigate to http://localhost:3000
2. Submit a TikTok recipe URL
3. Verify macro nutrition shows **real values** (not 0!)
4. Check calories > 0, protein > 0

### 4.4 Verify Storybook
```bash
npm run storybook
```

Navigate to: Components > RecipeDisplay > WithMacros

Verify macro badges display correctly

---

## ✅ Success Criteria

Verify before marking complete:

- [ ] All unit tests pass (`npm run test lib/`)
- [ ] All integration tests pass (`npm run test app/api/`)
- [ ] All tests pass (`npm run test`)
- [ ] No TypeScript errors (`npm run build`)
- [ ] Browser test shows real calories/protein (not 0)
- [ ] Storybook WithMacros story renders correctly
- [ ] Error handling works (try unknown ingredient)
- [ ] Rate limit error returns 429 status
- [ ] Missing API key returns 500 with helpful message

---

## 📝 Migration Report

After completing migration, provide summary:

```markdown
## Migration Summary

### ✅ Completed
- [x] Updated API client tests (USDA mocks)
- [x] Implemented USDA API client
- [x] Updated route environment variable
- [x] All tests passing
- [x] Manual verification (real data!)

### 📊 Test Results
- Total tests: X
- Passing: X
- Failing: 0
- Coverage: X%

### 🔄 Files Changed
- Modified: lib/api-client.ts (full rewrite for USDA)
- Modified: lib/api-client.test.ts (USDA mocks)
- Modified: app/api/calculate-macros/route.ts (env var only)

### ✨ Files Unchanged (Proof of Good Architecture!)
- Unchanged: lib/nutrition.ts (aggregation logic)
- Unchanged: lib/ingredients.ts (normalization logic)
- Unchanged: app/components/RecipeDisplay.tsx (UI)
- Unchanged: All component tests

### 🎉 Results
- **Before**: Calories = 0, Protein = 0 (API Ninjas paywall)
- **After**: Calories = 450, Protein = 42g (USDA real data!)

### ⏱️ Migration Time
- Update tests: X min
- Implement USDA client: X min
- Update route: X min
- Total: ~X min

### 🧪 TDD Value Demonstrated
- Tests guided the entire migration
- Confident nothing broke (all tests pass)
- Only changed API client - everything else works
- This is the power of TDD!
```

---

## 🎓 Key Talking Points for Demo

**"Real-world problem encountered..."**
> "We built the feature, deployed it, then discovered API Ninjas free tier doesn't include the data we need. Calories and protein show as 0. Feature is broken."

**"This is where TDD saves us..."**
> "Because we wrote tests first, we can migrate with confidence. Our tests define the behavior, not the implementation. Change the implementation, tests verify behavior stays the same."

**"Watch how isolated the changes are..."**
> "Only updating `lib/api-client.ts` and changing one env var. Everything else? Unchanged. This is good architecture - the API client is properly isolated."

**"Tests guide the migration..."**
> "Update test mocks first (Red), implement USDA client (Green), run tests (all pass!). We're done. No manual testing needed."

**"Better final product..."**
> "USDA data is free, complete, and government-backed. Higher rate limits (1000/hour). More reliable. And we migrated in 20 minutes with full confidence."

---

## 🚀 Ready to Begin?

```bash
# Get USDA API key
open https://fdc.nal.usda.gov/api-key-signup.html

# Start with tests
npm run test -- --watch

# Begin Phase 1 (Red): Update tests
```

Show me test output after each phase!
