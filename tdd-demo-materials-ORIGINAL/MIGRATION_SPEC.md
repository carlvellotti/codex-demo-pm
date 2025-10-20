# Migration Spec: API Ninjas → USDA FoodData Central

## The Problem

We implemented macro nutrition estimation using API Ninjas, but discovered their free tier paywalls critical data:

```json
{
  "calories": "Only available for premium subscribers.",
  "protein_g": "Only available for premium subscribers.",
  "fat_total_g": 14.8  // ✅ Works
}
```

This makes the feature unusable - calories and protein show as 0.

## The Solution

Migrate to **USDA FoodData Central API**:
- ✅ Truly free (public domain data)
- ✅ Complete nutrition data (no paywall)
- ✅ 1,000 requests/hour (vs API Ninjas unknown)
- ✅ Government-backed (reliable)

## Why This Is Great for TDD Demo

**Perfect teaching moment:**
1. "We built it with TDD, now requirements changed"
2. "Our tests guide the refactor"
3. "Only need to change API client - tests ensure nothing breaks"
4. "Run tests → all pass → confident it works"

## What Changes

### Changed Files
- ✅ `lib/api-client.ts` - New USDA API logic
- ✅ `lib/api-client.test.ts` - Update mocks for USDA
- ✅ `app/api/calculate-macros/route.ts` - Change env var name

### Unchanged Files
- ✅ `lib/nutrition.ts` - No changes (same aggregation logic)
- ✅ `lib/ingredients.ts` - No changes (same normalization)
- ✅ `app/components/RecipeDisplay.tsx` - No changes (same display)
- ✅ All component tests - No changes

**This demonstrates**: Good architecture means isolated changes!

## USDA API Overview

### Key Difference: 2-Step Process

**API Ninjas (old):**
```
ingredient → nutrition data (1 call)
```

**USDA (new):**
```
ingredient → search for food → get FDC ID → fetch nutrition (2 calls per ingredient)
```

### Step 1: Search for Food
```bash
GET https://api.nal.usda.gov/fdc/v1/foods/search?query=chicken%20breast&api_key=YOUR_KEY
```

**Response:**
```json
{
  "foods": [
    {
      "fdcId": 171477,
      "description": "Chicken, broilers or fryers, breast, meat only, raw",
      "foodNutrients": [
        { "nutrientId": 1008, "nutrientName": "Energy", "value": 120, "unitName": "kcal" },
        { "nutrientId": 1003, "nutrientName": "Protein", "value": 22.5, "unitName": "g" }
      ]
    }
  ]
}
```

### Step 2: Get Details (if needed)
For our use case, **search response has everything we need** - nutrients are included!

## New API Client Design

### Environment Variable
```bash
# Old
API_NINJAS_KEY=xxx

# New
USDA_API_KEY=xxx
```

Get key from: https://fdc.nal.usda.gov/api-key-signup.html

### New Function Signature
```typescript
// lib/api-client.ts
export async function fetchNutrition(ingredient: string): Promise<NutritionResponse | null>
```

**Same signature!** This means:
- No changes to `calculate-macros/route.ts` logic
- Just update env var check
- Tests verify behavior stays the same

### Implementation Strategy

```typescript
// lib/api-client.ts (new implementation)

const API_ENDPOINT = 'https://api.nal.usda.gov/fdc/v1/foods/search';

export async function fetchNutrition(ingredient: string): Promise<NutritionResponse | null> {
  const apiKey = process.env.USDA_API_KEY;

  if (!apiKey || apiKey === 'undefined') {
    throw new ConfigurationError('USDA_API_KEY is not configured');
  }

  // 1. Search for food
  const response = await fetch(
    `${API_ENDPOINT}?query=${encodeURIComponent(ingredient)}&api_key=${apiKey}&pageSize=1`
  );

  const data = await response.json();

  if (!data.foods || data.foods.length === 0) {
    return null; // Unknown ingredient
  }

  // 2. Extract nutrients from first result
  const food = data.foods[0];
  const nutrients = food.foodNutrients || [];

  // Map USDA nutrient IDs to our format
  const findNutrient = (id: number) => nutrients.find(n => n.nutrientId === id);

  return {
    name: food.description,
    calories: findNutrient(1008)?.value ?? 0,           // Energy (kcal)
    protein_g: findNutrient(1003)?.value ?? 0,          // Protein
    carbohydrates_total_g: findNutrient(1005)?.value ?? 0, // Carbs
    fat_total_g: findNutrient(1004)?.value ?? 0,        // Total fat
    fiber_g: findNutrient(1079)?.value ?? 0,            // Fiber
    serving_size_g: 100, // USDA uses 100g standard
  };
}
```

### USDA Nutrient IDs

| Nutrient | USDA ID |
|----------|---------|
| Energy (Calories) | 1008 |
| Protein | 1003 |
| Carbohydrates | 1005 |
| Total Fat | 1004 |
| Fiber | 1079 |
| Sugars | 2000 |
| Sodium | 1093 |

## Test Changes

### Unit Tests (lib/api-client.test.ts)

**What changes:**
- Mock USDA search response instead of API Ninjas
- Update expected response format
- Test nutrient ID mapping

**Example:**
```typescript
const mockUSDAResponse = {
  foods: [{
    fdcId: 171477,
    description: "Chicken, broilers or fryers, breast, meat only, raw",
    foodNutrients: [
      { nutrientId: 1008, nutrientName: "Energy", value: 120, unitName: "kcal" },
      { nutrientId: 1003, nutrientName: "Protein", value: 22.5, unitName: "g" },
      { nutrientId: 1005, nutrientName: "Carbohydrate, by difference", value: 0, unitName: "g" },
      { nutrientId: 1004, nutrientName: "Total lipid (fat)", value: 2.6, unitName: "g" },
      { nutrientId: 1079, nutrientName: "Fiber, total dietary", value: 0, unitName: "g" }
    ]
  }]
};

test('fetches nutrition from USDA API', async () => {
  global.fetch = vi.fn().mockResolvedValue({
    ok: true,
    json: async () => mockUSDAResponse
  });

  const result = await fetchNutrition('chicken breast');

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
```

### Integration Tests

**What changes:**
- Update API endpoint in mocks
- Update expected response structure

**What stays the same:**
- All behavior tests (error handling, retries, timeouts)
- Route tests (calculate-macros still works the same)

## Migration Steps (TDD Workflow)

### Step 1: Update Tests (Red)
```bash
# Update api-client.test.ts with USDA mocks
# Run tests → should fail (still using API Ninjas implementation)
npm run test lib/api-client.test.ts
```

### Step 2: Implement USDA Client (Green)
```bash
# Update lib/api-client.ts with USDA implementation
# Run tests → should pass
npm run test lib/api-client.test.ts
```

### Step 3: Update Route Env Var
```typescript
// app/api/calculate-macros/route.ts
const apiKey = process.env.USDA_API_KEY; // Changed from API_NINJAS_KEY
if (!apiKey || apiKey === 'undefined') {
  return NextResponse.json(
    { error: 'USDA_API_KEY is not configured' },
    { status: 500 },
  );
}
```

### Step 4: Run All Tests
```bash
npm run test
# All tests should pass - nothing else changed!
```

### Step 5: Manual Verification
```bash
# Update .env.local
USDA_API_KEY=your_key_here

# Test in browser
# Submit TikTok URL → see real calories/protein data!
```

## Error Handling (Same as Before)

```typescript
// USDA-specific errors
- No results → return null (unknown ingredient)
- 429 rate limit → throw RateLimitError
- Timeout → throw TimeoutError
- Missing API key → throw ConfigurationError
- Network error → retry 3 times
```

## Edge Cases to Test

```typescript
// 1. Unknown ingredient
fetchNutrition('xyzabc123') → null

// 2. Partial nutrient data
// Some foods might not have all nutrients
// Use ?? 0 fallback

// 3. Multiple search results
// Use first result (most relevant)

// 4. Missing nutrient IDs
// Some foods might not have fiber/sugar
// Return 0 for missing nutrients
```

## Success Criteria

- [ ] All existing tests pass (no regression)
- [ ] USDA API returns real calories/protein (not 0)
- [ ] Error handling works (rate limits, timeouts, unknown ingredients)
- [ ] Storybook WithMacros story shows real data
- [ ] No changes to RecipeDisplay component needed
- [ ] No changes to nutrition aggregation logic

## Talking Points for Demo

**"We hit a real-world problem..."**
- "Implemented with API Ninjas, but free tier doesn't include calories/protein"
- "This is exactly why we wrote tests first!"

**"Our tests guide the migration..."**
- "Update test mocks to USDA format"
- "Tests fail (Red) - good, that's expected"
- "Implement USDA client"
- "Tests pass (Green) - confident it works"

**"Minimal changes needed..."**
- "Only changed lib/api-client.ts"
- "Same function signature = no ripple effects"
- "All other tests still pass"
- "This is good architecture!"

**"Better final product..."**
- "USDA data is free and complete"
- "Higher rate limits"
- "Government-backed reliability"

## Files to Update in Demo

### 1. Get USDA API Key
```bash
# Sign up (free, no credit card)
open https://fdc.nal.usda.gov/api-key-signup.html

# Add to .env.local
USDA_API_KEY=your_key_here
```

### 2. Update lib/api-client.ts
Replace entire file with USDA implementation (see above)

### 3. Update lib/api-client.test.ts
Replace API Ninjas mocks with USDA mocks

### 4. Update app/api/calculate-macros/route.ts
```typescript
// Line 28-34: Change env var check
const apiKey = process.env.USDA_API_KEY;
if (!apiKey || apiKey === 'undefined') {
  return NextResponse.json(
    { error: 'USDA_API_KEY is not configured' },
    { status: 500 },
  );
}
```

### 5. Run Tests
```bash
npm run test
# All should pass ✅
```

### 6. Test in Browser
Submit TikTok URL → see real macro data!

## Time Estimate

- Update tests: 5 min
- Implement USDA client: 10 min
- Update route: 2 min
- Run all tests: 1 min
- Manual verification: 2 min

**Total: ~20 minutes**

## Bonus: This Demonstrates TDD Value

**Without TDD:**
- "Hmm, does everything still work?"
- "Need to manually test all edge cases"
- "Not sure if I broke something"
- "Takes hours to verify"

**With TDD:**
- Run `npm run test`
- All pass ✅
- Confident nothing broke
- Takes 30 seconds

---

**Ready to migrate? See IMPLEMENT_MIGRATION.md for the autonomous prompt.**
