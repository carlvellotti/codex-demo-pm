# Testing Guidelines for AI-Assisted Development

This document provides a framework for designing comprehensive test suites when working with AI agents. Use this as a reference when creating test plans for new features.

## The Mental Model: "What Could Go Wrong?"

When designing tests for any feature, ask these four questions:

1. **What is the input?** (What data does this function/component/API receive?)
2. **What is the output?** (What should it return or display?)
3. **What could go wrong?** (Edge cases, errors, invalid data)
4. **What are the boundaries?** (Empty arrays, null values, very large numbers, missing fields)

## The Test Design Process

Follow this 5-step process to systematically design tests:

### Step 1: Read Requirements
- What does this feature do?
- What are the user stories?
- What are the acceptance criteria?

### Step 2: Map Data Flow
- Trace the path: User input → Processing → Storage → Display
- Identify all transformations
- Note all external dependencies (APIs, databases, file system)

### Step 3: Identify Risk Points
- Where could this fail?
- What depends on external services?
- What involves user input?
- What has complex business logic?
- What has security implications?

### Step 4: List Assumptions
- What are we assuming will always be true?
- "The API will always return all fields"
- "Ingredients are always in standard format"
- "Network will always be fast"
- "Users will provide valid input"

### Step 5: Challenge Assumptions
- What if those assumptions are wrong?
- For each assumption, write a test for when it fails

## Choosing the Right Test Layer

### Unit Tests (50% of test suite)

**Use for:**
- Pure functions (no side effects)
- Business logic calculations
- Data transformations
- Utility functions
- Input validation
- String parsing

**Characteristics:**
- No network calls
- No database access
- No file system operations
- No UI rendering
- Input → Output, fully predictable
- Fast to run (milliseconds)
- Easy to debug (small scope)

**Example from macro nutrition feature:**
```typescript
// ✅ Unit test - pure calculation
function aggregateMacros(responses: NutritionResponse[]): MacroNutrition

// ✅ Unit test - string transformation
function normalizeIngredient(ingredient: string): string

// ✅ Unit test - formatting logic
function formatMacroValue(value: number): string
```

**Why 50%?**
- Catch most bugs early
- Fast feedback loop
- Easy to maintain
- Build foundation for higher-level tests

### Integration Tests (15% of test suite)

**Use for:**
- API routes calling external services
- Multiple modules working together
- Database operations
- File system operations
- Third-party API integrations

**Characteristics:**
- Crosses boundaries (network, database, file system)
- Tests contracts between services
- May use mocks for external services
- Slower than unit tests (seconds)
- Tests realistic scenarios

**Example from macro nutrition feature:**
```typescript
// ✅ Integration test - API route + external API
POST /api/calculate-macros → calls API Ninjas → returns aggregated data

// ✅ Integration test - coordinating multiple operations
POST /api/extract-recipe → Gemini + API Ninjas + aggregation

// ✅ Integration test - real HTTP calls (with test API key)
API Ninjas integration with real endpoint
```

**Why 15%?**
- Slower to run than unit tests
- Harder to debug (multiple components)
- But necessary to verify boundaries work
- Focus on critical integrations only

### Component Tests (30% of test suite)

**Use for:**
- React/UI component rendering
- User interactions (clicks, form inputs)
- Conditional rendering logic
- Props validation
- State management

**Characteristics:**
- Tests React rendering engine
- Verifies what user sees
- Tests behavior, not implementation
- Uses testing-library patterns
- Relatively fast (with jsdom)

**Example from macro nutrition feature:**
```typescript
// ✅ Component test - conditional rendering
RecipeDisplay renders macros when present
RecipeDisplay hides macros when missing

// ✅ Component test - formatting
Macro values display with correct precision

// ✅ Component test - complex feature
PDF export includes macros section
```

**Why 30%?**
- Tests user-facing behavior
- Catches UI bugs
- Still relatively fast
- Gives confidence in UX

### E2E Tests (5% of test suite)

**Use for:**
- Critical user flows only
- Full stack integration
- Real browser testing
- Acceptance testing

**Characteristics:**
- Very slow (seconds per test)
- Fragile (break on UI changes)
- Expensive to maintain
- Tests everything together
- Use real browser (Playwright/Cypress)

**Example from macro nutrition feature:**
```typescript
// ✅ E2E test - critical path only
User submits TikTok URL → sees recipe with macros → exports PDF

// ❌ Don't E2E test - covered by unit/integration
Individual macro calculations
API error handling
Ingredient parsing
```

**Why only 5%?**
- Slowest tests
- Hardest to debug
- Most fragile
- Unit/integration tests catch most bugs
- Use only for critical happy path

## What to Test vs What to Skip

### ✅ Always Test

1. **Public APIs** - Any function/component used by other code
2. **Business logic** - Calculations, transformations, decisions
3. **Error handling** - What happens when things fail?
4. **Edge cases** - Empty arrays, null, undefined, very large numbers
5. **User-facing features** - Anything users interact with
6. **Data transformations** - Input format → output format
7. **Conditional logic** - if/else branches, switch statements
8. **Boundary conditions** - Min/max values, limits

### ❌ Don't Test

1. **Third-party libraries** - Trust that axios, React, Next.js work
2. **Framework code** - Don't test Next.js routing, React hooks
3. **Simple getters/setters** - No logic to test
4. **Mocked implementations** - You're testing the mock, not real code
5. **Constants** - `const API_URL = "..."` doesn't need tests
6. **Trivial functions** - One-line passthrough functions
7. **Private implementation details** - Test behavior, not internals

## Test Categories and Examples

### 1. Happy Path Tests

**Purpose:** Verify core functionality works with typical inputs

**Example:**
```typescript
test('aggregates macros from multiple ingredients', () => {
  const input = [
    { calories: 200, protein: 10, carbs: 20, fat: 5 },
    { calories: 150, protein: 8, carbs: 15, fat: 3 }
  ]
  const result = aggregateMacros(input)
  expect(result).toEqual({
    calories: 350,
    protein: 18,
    carbs: 35,
    fat: 8
  })
})
```

**Why:** Ensures the main use case works before testing edge cases

### 2. Edge Case Tests

**Purpose:** Verify behavior with unusual but valid inputs

**Examples:**
```typescript
// Empty input
test('returns zero macros for empty array', () => {
  expect(aggregateMacros([])).toEqual({
    calories: 0, protein: 0, carbs: 0, fat: 0, fiber: 0
  })
})

// Missing optional fields
test('handles missing fiber values', () => {
  const input = [
    { calories: 100, protein: 5, carbs: 10, fat: 2 }, // no fiber
    { calories: 100, protein: 5, carbs: 10, fat: 2, fiber: 3 }
  ]
  const result = aggregateMacros(input)
  expect(result.fiber).toBe(3) // not NaN or undefined
})

// Single item
test('aggregates single ingredient correctly', () => {
  const input = [{ calories: 100, protein: 5, carbs: 10, fat: 2 }]
  const result = aggregateMacros(input)
  expect(result.calories).toBe(100)
})

// Very large array
test('handles 100 ingredients efficiently', () => {
  const input = Array(100).fill({ calories: 10, protein: 1, carbs: 2, fat: 0.5 })
  const result = aggregateMacros(input)
  expect(result.calories).toBe(1000)
})
```

**Why:** Real-world data is messy, edge cases happen often

### 3. Error Handling Tests

**Purpose:** Verify graceful failure and error messages

**Examples:**
```typescript
test('throws ConfigurationError when API key is missing', async () => {
  delete process.env.API_NINJAS_KEY
  await expect(fetchNutrition('chicken')).rejects.toThrow(ConfigurationError)
})

test('retries on network failure up to 3 times', async () => {
  mockApiNinjas.mockRejectedValue(new NetworkError())
  await expect(fetchNutrition('chicken')).rejects.toThrow()
  expect(mockApiNinjas).toHaveBeenCalledTimes(3)
})

test('returns 429 status on rate limit', async () => {
  mockApiNinjas.mockResolvedValue({ status: 429 })
  const response = await POST('/api/calculate-macros', { ingredients: ['chicken'] })
  expect(response.status).toBe(429)
  expect(response.body.error).toContain('rate limit')
})
```

**Why:** Errors should be informative and handled gracefully

### 4. Data Format Tests

**Purpose:** Verify handling of different input/output formats

**Examples:**
```typescript
test('handles API Ninjas response format', () => {
  const apiResponse = [{
    name: "chicken breast",
    calories: 165,
    serving_size_g: 100,
    fat_total_g: 3.6,
    protein_g: 31,
    carbohydrates_total_g: 0,
    fiber_g: 0
  }]
  const result = transformApiResponse(apiResponse)
  expect(result).toHaveProperty('calories')
  expect(result).toHaveProperty('protein')
})

test('removes HTML tags from Gemini output', () => {
  const input = "<strong>chicken breast</strong> (1 lb)"
  const result = normalizeIngredient(input)
  expect(result).toBe("chicken breast 1 lb")
  expect(result).not.toContain('<strong>')
})
```

**Why:** External APIs have specific formats we must handle correctly

### 5. Boundary Tests

**Purpose:** Test limits and extremes

**Examples:**
```typescript
test('handles zero calories', () => {
  const input = [{ calories: 0, protein: 0, carbs: 0, fat: 0 }]
  expect(aggregateMacros(input).calories).toBe(0)
})

test('handles very precise decimal values', () => {
  const input = [{ calories: 123.456789, protein: 12.3456, carbs: 23.4567, fat: 3.4567 }]
  const result = aggregateMacros(input)
  expect(result.calories).toBe(123) // whole number
  expect(result.protein).toBe(12.3) // 1 decimal
})

test('handles maximum ingredient count', () => {
  const input = Array(50).fill({ calories: 10, protein: 1, carbs: 2, fat: 0.5 })
  const result = aggregateMacros(input)
  expect(result.calories).toBe(500)
})
```

**Why:** Code often breaks at boundaries (0, max, min)

### 6. Integration Tests

**Purpose:** Verify modules work together

**Examples:**
```typescript
test('calculate-macros route calls API Ninjas in parallel', async () => {
  const ingredients = ['chicken', 'rice', 'broccoli']
  await POST('/api/calculate-macros', { ingredients })

  // Verify all 3 API calls happened concurrently
  expect(mockApiNinjas).toHaveBeenCalledTimes(3)
  expect(mockPromiseAll).toHaveBeenCalled()
})

test('extract-recipe appends macros to recipe object', async () => {
  const response = await POST('/api/extract-recipe', {
    url: 'https://tiktok.com/@user/video/123'
  })

  expect(response.body.recipe).toHaveProperty('title')
  expect(response.body.recipe).toHaveProperty('ingredients')
  expect(response.body.recipe).toHaveProperty('macros')
  expect(response.body.recipe.macros).toHaveProperty('calories')
})
```

**Why:** Integration bugs happen at boundaries between modules

## Testing Checklist

When creating a test plan, ensure you've covered:

- [ ] **Happy path** - Main use case works
- [ ] **Empty input** - Handles empty arrays, null, undefined
- [ ] **Invalid input** - Rejects or sanitizes bad data
- [ ] **Missing data** - Handles optional fields gracefully
- [ ] **Boundary values** - Min, max, zero, negative
- [ ] **Error conditions** - Network failures, timeouts, rate limits
- [ ] **Data formats** - Parses API responses correctly
- [ ] **Output format** - Returns data in expected structure
- [ ] **Performance** - Completes within acceptable time
- [ ] **Concurrent operations** - Handles parallel requests
- [ ] **Idempotency** - Same input → same output
- [ ] **Side effects** - No unintended mutations

## Test Naming Convention

Use descriptive test names that explain:
1. What is being tested
2. Under what conditions
3. What the expected result is

**Good:**
```typescript
test('aggregateMacros returns zero macros for empty array')
test('normalizeIngredient removes HTML tags from Gemini output')
test('fetchNutrition retries 3 times on network failure')
test('RecipeDisplay renders macros section when macros present')
```

**Bad:**
```typescript
test('it works')
test('test aggregateMacros')
test('edge case')
```

## Mock vs Real Data

### When to Mock
- External API calls (in unit/integration tests)
- Slow operations (database queries, file I/O)
- Non-deterministic behavior (random, timestamps)
- Third-party services

### When to Use Real Data
- Integration tests with test API keys
- E2E tests
- Visual regression tests
- Performance benchmarks

### Example Mock
```typescript
// Mock API Ninjas response
const mockChickenNutrition = {
  name: "chicken breast",
  calories: 165,
  serving_size_g: 100,
  fat_total_g: 3.6,
  protein_g: 31,
  carbohydrates_total_g: 0,
  fiber_g: 0
}

beforeEach(() => {
  mockApiNinjas.mockResolvedValue([mockChickenNutrition])
})
```

## Test Data Management

**Organize test fixtures:**
```
__fixtures__/
  recipes.ts          # Sample recipe objects
  api-responses.ts    # Mock API responses
  ingredients.ts      # Sample ingredients
```

**Example fixture:**
```typescript
// __fixtures__/api-responses.ts
export const mockApiNinjasResponses = {
  chicken: {
    name: "chicken breast",
    calories: 165,
    protein_g: 31,
    // ...
  },
  rice: {
    name: "white rice",
    calories: 130,
    protein_g: 2.7,
    // ...
  }
}
```

## Coverage Goals

- **Unit tests**: 90% coverage (functions, branches)
- **Integration tests**: 80% coverage (API routes, critical paths)
- **Component tests**: 85% coverage (UI components, user flows)
- **E2E tests**: Critical user journeys only (not coverage-based)

**Don't chase 100% coverage** - focus on high-risk areas and business logic.

## Test Execution Strategy

### Development (Red-Green-Refactor)
```bash
# Watch mode for active development
npm run test -- --watch

# Run specific test file
npm run test lib/nutrition.test.ts

# Run tests matching pattern
npm run test -- --grep "aggregateMacros"
```

### CI/CD Pipeline
```yaml
# Run all tests in parallel
- unit tests (fast, run on every commit)
- integration tests (medium, run on PR)
- component tests (medium, run on PR)
- E2E tests (slow, run on merge to main)
- visual regression (run on PR with Chromatic)
```

## Common Testing Anti-Patterns

### ❌ Testing Implementation Details
```typescript
// Bad - tests internal state
expect(component.state.isLoading).toBe(true)

// Good - tests user-visible behavior
expect(screen.getByText('Loading...')).toBeInTheDocument()
```

### ❌ Overly Coupled Tests
```typescript
// Bad - test depends on exact order of API calls
expect(mockApi).toHaveBeenNthCalledWith(1, 'chicken')
expect(mockApi).toHaveBeenNthCalledWith(2, 'rice')

// Good - test verifies all calls happened
expect(mockApi).toHaveBeenCalledWith('chicken')
expect(mockApi).toHaveBeenCalledWith('rice')
```

### ❌ Testing Multiple Things at Once
```typescript
// Bad - one test for everything
test('API works', () => {
  // tests happy path
  // tests error handling
  // tests edge cases
  // 100 lines of test code
})

// Good - separate focused tests
test('returns nutrition data for valid ingredient')
test('throws error when API key is missing')
test('handles empty ingredient list')
```

## Summary

**The key to effective testing with AI agents:**

1. **Think systematically** - Use the "What Could Go Wrong?" framework
2. **Map the data flow** - Understand transformations and boundaries
3. **Challenge assumptions** - Write tests for when assumptions fail
4. **Choose the right layer** - Unit for logic, integration for boundaries, E2E for flows
5. **Test behavior, not implementation** - What the user sees, not how it works
6. **Write tests first** - Red-Green-Refactor cycle ensures testable code
7. **Keep tests simple** - One test, one concept, clear assertions

When in doubt, ask:
- "What could break?"
- "How would a user trigger this?"
- "What error message would help debug this?"

Good tests are **readable**, **maintainable**, and **catch real bugs**.
