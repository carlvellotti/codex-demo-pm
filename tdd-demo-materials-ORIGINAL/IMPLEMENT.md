# Implementation Prompt: Recipe Display with Macro Nutrition

**Copy and paste this entire document into Codex to trigger autonomous implementation.**

---

## Instructions for AI Agent

Please implement the "Recipe Display with Macro Nutrition" feature following Test-Driven Development (TDD) principles.

### 📋 Read These Specifications First

Before starting, read these files to understand requirements:

1. **spec/requirements.md** - Feature requirements, API integration, data flow
2. **spec/test-plan.md** - Comprehensive test suite with rationale
3. **spec/DESIGN_RULES.md** - Design system constraints
4. **guidelines/TESTING_GUIDELINES.md** - Testing philosophy and best practices

### 🎯 Project Context

**Project**: TikTok Recipe Bot (Next.js 14 + React + TypeScript)
**Feature**: Add macro nutrition estimation using API Ninjas Nutrition API
**Approach**: TDD (Red-Green-Refactor)

**Key Files to Modify:**
- Create: `lib/nutrition.ts`, `lib/ingredients.ts`, `lib/api-client.ts`
- Create: `app/api/calculate-macros/route.ts`
- Modify: `app/api/extract-recipe/route.ts`
- Component: `app/components/RecipeDisplay.tsx` (macros display already exists)

### 🔴 Phase 1: Red - Write Failing Tests

Create comprehensive test files BEFORE implementing any features:

#### 1.1 Unit Tests
```bash
# Create test files with all test cases from spec/test-plan.md
- lib/nutrition.test.ts
- lib/ingredients.test.ts
- lib/api-client.test.ts
```

**Requirements:**
- Use Vitest as test framework
- Include all test cases from test-plan.md
- Add WHY comments explaining each test
- Tests should fail (functions don't exist yet)

**Run to verify Red state:**
```bash
npm run test
```

All tests should fail ❌

#### 1.2 Integration Tests
```bash
# Create integration test files
- app/api/calculate-macros/route.test.ts
- lib/api-ninjas.integration.test.ts
```

**Requirements:**
- Mock API Ninjas responses
- Test error handling (network failures, rate limits, missing API key)
- Test parallel execution (Promise.all)
- Tests should fail (route doesn't exist yet)

#### 1.3 Component Tests
```bash
# Create component test file
- app/components/RecipeDisplay.test.tsx
```

**Requirements:**
- Test macro rendering when present
- Test macro hiding when missing
- Test formatting (calories whole number, macros 1 decimal)
- Test PDF export includes macros
- Use @testing-library/react

### 🟢 Phase 2: Green - Implement Features

Implement minimal code to make tests pass:

#### 2.1 Utility Functions
```typescript
// lib/nutrition.ts
export function aggregateMacros(apiResponses: NutritionResponse[]): MacroNutrition {
  // Implement to pass tests
}

// lib/ingredients.ts
export function normalizeIngredient(ingredient: string): string {
  // Remove HTML tags, trim whitespace
  // Handle Gemini's <strong>ingredient</strong> (amount) format
}

// lib/api-client.ts
export async function fetchNutrition(ingredient: string): Promise<NutritionResponse | null> {
  // Call API Ninjas with proper error handling
  // Timeout: 10 seconds
  // Retry: 3 times on network failure
  // Handle 429 rate limit
}
```

**Run tests after each function:**
```bash
npm run test lib/
```

Unit tests should pass ✅

#### 2.2 API Route
```typescript
// app/api/calculate-macros/route.ts
export async function POST(request: NextRequest) {
  // 1. Parse ingredients from request body
  // 2. Validate inputs (return 400 if invalid)
  // 3. Check API_NINJAS_KEY exists (return 500 if missing)
  // 4. Fetch nutrition for all ingredients in PARALLEL (Promise.all)
  // 5. Aggregate using lib/nutrition.ts
  // 6. Return { macros, ingredientBreakdown }
}
```

**Environment variable:**
```bash
API_NINJAS_KEY=your_api_key_here
```

**Run integration tests:**
```bash
npm run test app/api/calculate-macros
```

Integration tests should pass ✅

#### 2.3 Modify Existing Route
```typescript
// app/api/extract-recipe/route.ts
// After line 169 (after recipe extraction succeeds):

try {
  // Call internal /api/calculate-macros with ingredients
  const macrosResponse = await fetch('http://localhost:3000/api/calculate-macros', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ ingredients: recipe.ingredients })
  })

  if (macrosResponse.ok) {
    const { macros } = await macrosResponse.json()
    recipe.macros = macros
  }
  // If macros calculation fails, continue without macros (graceful degradation)
} catch (error) {
  console.error('Failed to calculate macros:', error)
  // Continue without macros
}
```

**Run all tests:**
```bash
npm run test
```

All tests should pass ✅

### ♻️ Phase 3: Refactor

Now that tests pass, improve code quality:

#### 3.1 Extract Constants
```typescript
// lib/constants.ts
export const API_NINJAS_BASE_URL = 'https://api.api-ninjas.com/v1'
export const NUTRITION_API_TIMEOUT = 10000 // 10 seconds
export const MAX_RETRIES = 3
export const MACRO_DECIMAL_PLACES = 1
```

#### 3.2 Improve Error Messages
```typescript
// Make errors informative
throw new ConfigurationError(
  'API_NINJAS_KEY environment variable is not set. ' +
  'Please add it to .env.local'
)

throw new RateLimitError(
  'API Ninjas rate limit exceeded. Please try again later.',
  { retryAfter: response.headers['retry-after'] }
)
```

#### 3.3 Add JSDoc Comments
```typescript
/**
 * Aggregates macro nutrition data from multiple API Ninjas responses.
 *
 * @param apiResponses - Array of nutrition responses from API Ninjas
 * @returns Summed macro nutrition values with 1 decimal precision
 *
 * @example
 * const responses = [
 *   { calories: 165, protein_g: 31, ... },
 *   { calories: 130, protein_g: 2.7, ... }
 * ]
 * const macros = aggregateMacros(responses)
 * // { calories: 295, protein: 33.7, ... }
 */
export function aggregateMacros(apiResponses: NutritionResponse[]): MacroNutrition
```

#### 3.4 Improve Type Safety
```typescript
// Add proper TypeScript types for all functions
// Use strict null checks
// Avoid 'any' types
```

**Run tests after refactoring:**
```bash
npm run test
```

All tests should still pass ✅

### 📊 Phase 4: Visual Testing

#### 4.1 Verify Storybook Story
```bash
# Check if RecipeDisplay.stories.tsx has 'WithMacros' variant
# If not, add it following existing story patterns
```

#### 4.2 Start Storybook
```bash
npm run storybook
# Navigate to Components > RecipeDisplay > WithMacros
```

#### 4.3 Visual Verification Checklist
- [ ] Macro badges display inline with cook time and servings
- [ ] Calories show as whole number (e.g., "450 cal")
- [ ] Macros show 1 decimal place (e.g., "12.0g protein")
- [ ] Colors match design tokens (if defined)
- [ ] Layout is responsive (test mobile viewport)
- [ ] PDF export includes macro nutrition section

### 🧪 Phase 5: End-to-End Testing

#### 5.1 Create E2E Test (Optional)
```typescript
// e2e/recipe-macros.spec.ts
test('user submits TikTok URL and sees macro nutrition', async ({ page }) => {
  await page.goto('http://localhost:3000')
  await page.fill('input[type="text"]', 'https://www.tiktok.com/@user/video/123')
  await page.click('button[type="submit"]')

  // Wait for recipe to load
  await page.waitForSelector('text=/calories/i')

  // Verify macros display
  expect(await page.textContent('body')).toContain('cal')
  expect(await page.textContent('body')).toContain('protein')
  expect(await page.textContent('body')).toContain('carbs')
})
```

### ✅ Success Criteria

Before marking this complete, verify:

- [ ] All unit tests pass (90%+ coverage)
- [ ] All integration tests pass (80%+ coverage)
- [ ] All component tests pass (85%+ coverage)
- [ ] No TypeScript errors (`npm run build` succeeds)
- [ ] Storybook WithMacros story renders correctly
- [ ] API Ninjas integration works with real API key
- [ ] Error handling is graceful (continues without macros on failure)
- [ ] Code follows DESIGN_RULES.md constraints
- [ ] JSDoc comments added to all public functions
- [ ] No magic numbers (all extracted to constants)

### 📝 Implementation Report

After completing all phases, provide a summary:

```markdown
## Implementation Summary

### ✅ Completed
- [ ] Unit tests (X tests, Y% coverage)
- [ ] Integration tests (X tests, Y% coverage)
- [ ] Component tests (X tests, Y% coverage)
- [ ] Feature implementation (all tests passing)
- [ ] Refactoring (code quality improvements)
- [ ] Visual verification (Storybook)
- [ ] E2E test (optional)

### 📊 Test Results
- Total tests: X
- Passing: X
- Failing: 0
- Coverage: X%

### 🐛 Issues Encountered
- [List any issues and how they were resolved]

### 🎨 Visual Review
- Storybook URL: http://localhost:6006/?path=/story/components-recipedisplay--with-macros
- Screenshot: [attach if possible]

### 📦 Files Created/Modified
- Created: lib/nutrition.ts, lib/ingredients.ts, lib/api-client.ts, lib/constants.ts
- Created: app/api/calculate-macros/route.ts
- Created: Tests (list all test files)
- Modified: app/api/extract-recipe/route.ts
```

---

## Notes for AI Agent

**Testing Philosophy:**
- Reference guidelines/TESTING_GUIDELINES.md for testing best practices
- Think "What Could Go Wrong?" for each function
- Test behavior, not implementation details
- Keep tests simple and focused

**Code Quality:**
- Follow TypeScript strict mode
- No 'any' types
- Proper error handling with informative messages
- Extract magic numbers to constants
- Add JSDoc comments to all public functions

**Design System:**
- Follow DESIGN_RULES.md for component patterns
- Use existing RecipeDisplay component (macros rendering already exists)
- Ensure responsive design (mobile-first)

**Graceful Degradation:**
- If API Ninjas fails, recipe should still display without macros
- Log errors but don't crash
- Show user-friendly error messages

---

## Ready to Begin?

Run the following command to start:

```bash
npm run test -- --watch
```

Then begin Phase 1 (Red): Write failing tests.

Show me test output after each phase to verify progress.
