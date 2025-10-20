# Test Plan: Recipe Display with Macro Nutrition

## Testing Strategy
This feature uses **Test-Driven Development (TDD)** with the Red-Green-Refactor cycle:
1. **Red**: Write failing tests first
2. **Green**: Write minimal code to pass tests
3. **Refactor**: Improve code while keeping tests green

## How to Think About Testing

### The Mental Model: "What Could Go Wrong?"

When designing tests, ask yourself:
1. **What is the input?** (What data does this function/component receive?)
2. **What is the output?** (What should it return or display?)
3. **What could go wrong?** (Edge cases, errors, invalid data)
4. **What are the boundaries?** (Empty arrays, null values, very large numbers)

### Example: Testing `aggregateMacros` Function

**The Function:**
```typescript
function aggregateMacros(apiResponses: NutritionResponse[]): MacroNutrition
```

**Thinking Process:**

1. **Happy Path** - What's the most common use case?
   - Input: Array of 3-5 ingredients with nutrition data
   - Output: Sum of all macros
   - Test: "sums calories from multiple ingredients"

2. **Edge Cases** - What unusual but valid inputs exist?
   - Input: Empty array `[]`
   - Output: Should return zeros, not crash
   - Test: "returns zero macros for empty array"

   - Input: One ingredient has `fiber: 0` vs another has `fiber: undefined`
   - Output: Should handle both gracefully
   - Test: "handles missing fiber values gracefully"

3. **Data Format** - Does the function handle real API responses?
   - Input: Actual API Ninjas response structure
   - Output: Correctly extracts nested fields
   - Test: "handles API Ninjas response format"

4. **Output Format** - Is the output formatted correctly?
   - Input: `{calories: 450.6789, protein: 12.3456}`
   - Output: Should be rounded to 1 decimal
   - Test: "rounds values to 1 decimal place"

**Why These Tests?**
- **Happy path test** → Verifies core functionality works
- **Empty array test** → Prevents crashes on edge case
- **Missing data test** → API might not return all fields
- **Format test** → Ensures we understand API structure
- **Rounding test** → UX requirement (don't show 12.3456g)

### Deciding What Layer to Test

#### Unit Tests (50% of tests)
**When to use:**
- Pure functions (no side effects)
- Business logic calculations
- Data transformations
- Utility functions

**Example from our feature:**
- ✅ `aggregateMacros()` - Pure calculation, easy to test
- ✅ `normalizeIngredient()` - String transformation, no I/O
- ✅ `formatMacroValue()` - Formatting logic

**Why these are unit tests:**
- No network calls
- No database
- No UI rendering
- Input → Output, predictable

#### Integration Tests (15% of tests)
**When to use:**
- API routes that call external services
- Multiple modules working together
- Database operations
- File system operations

**Example from our feature:**
- ✅ `/api/calculate-macros` route - Calls external API Ninjas service
- ✅ `/api/extract-recipe` route - Coordinates multiple operations
- ✅ API Ninjas integration - Real HTTP calls (with test API key)

**Why these are integration tests:**
- Crosses boundaries (network, external API)
- Tests multiple modules together
- Verifies contracts between services

#### Component Tests (30% of tests)
**When to use:**
- UI components
- User interactions
- Conditional rendering
- Props validation

**Example from our feature:**
- ✅ `RecipeDisplay` with macros - Verifies UI renders correctly
- ✅ PDF export includes macros - Tests complex user flow
- ✅ Macro badges format correctly - Tests visual output

**Why these are component tests:**
- Tests React rendering logic
- Verifies user sees correct data
- Tests conditional display (macros present vs missing)

#### E2E Tests (5% of tests)
**When to use:**
- Critical user flows
- Full stack integration
- Cross-browser compatibility
- Real-world scenarios

**Example from our feature:**
- ✅ Submit TikTok URL → See recipe with macros
- ❌ Testing every edge case (too slow for E2E)

**Why only one E2E test:**
- E2E tests are slow and expensive
- Unit/integration tests catch most bugs
- E2E verifies the pieces connect correctly

### Test Coverage: What to Test vs What to Skip

#### ✅ Always Test:
1. **Public APIs** - Any function/component used by other code
2. **Business logic** - Calculations, transformations, decisions
3. **Error handling** - What happens when things fail?
4. **Edge cases** - Empty arrays, null, undefined, very large numbers
5. **User-facing features** - Anything users interact with

#### ❌ Don't Test:
1. **Third-party libraries** - Trust that axios, React, etc. work
2. **Framework code** - Next.js routing is tested by Next.js
3. **Simple getters/setters** - No logic to test
4. **Mocked implementations** - You're testing the mock, not real code
5. **Constants** - `const API_URL = "..."` doesn't need tests

### Example: Why We Test `normalizeIngredient()`

**The Function:**
```typescript
function normalizeIngredient(ingredient: string): string {
  // Removes HTML tags, trims whitespace, handles quantities
}
```

**Rationale for Testing:**

1. **It has business logic** - Not just a simple transformation
2. **Gemini output varies** - Might include `<strong>` tags or not
3. **API Ninjas is picky** - Wrong format = bad nutrition data
4. **Multiple edge cases** - With/without quantity, HTML tags, whitespace

**Tests we write:**
```typescript
test('removes HTML tags from Gemini output', () => {
  // Input: "<strong>chicken breast</strong> (1 lb)"
  // Output: "chicken breast 1 lb"
  // WHY: Gemini adds HTML formatting per our prompt
})

test('handles ingredients without quantity', () => {
  // Input: "salt to taste"
  // Output: "salt"
  // WHY: API Ninjas can't parse "to taste"
})
```

### Why We DON'T Test Certain Things

**Example: Why no test for `import axios from 'axios'`?**
- It's a third-party library
- Axios has its own tests
- We test our usage of axios, not axios itself

**Example: Why no test for every possible ingredient?**
- Infinite possibilities
- API Ninjas handles that
- We test our parsing logic, not their database

### The "What Could Break?" Checklist

For each function/component, ask:

**For `aggregateMacros`:**
- ❓ What if array is empty? → ✅ Test: returns zeros
- ❓ What if nutrition data is missing? → ✅ Test: handles missing fiber
- ❓ What if values are very precise? → ✅ Test: rounds correctly
- ❓ What if someone passes wrong type? → ✅ TypeScript handles this

**For `/api/calculate-macros` route:**
- ❓ What if ingredients array is empty? → ✅ Test: returns 400 error
- ❓ What if API Ninjas is down? → ✅ Test: handles network errors
- ❓ What if API key is missing? → ✅ Test: returns 500 error
- ❓ What if one ingredient fails but others succeed? → ✅ Test: partial failures
- ❓ What if API rate limit is hit? → ✅ Test: handles 429 response

**For `RecipeDisplay` component:**
- ❓ What if macros is undefined? → ✅ Test: doesn't render macros section
- ❓ What if macros is present? → ✅ Test: renders macros correctly
- ❓ What if user exports PDF? → ✅ Test: PDF includes macros

### How I Decided These Specific Tests

#### Process:
1. **Read requirements** - What does this feature do?
2. **Map data flow** - User input → API → calculation → display
3. **Identify risk points** - Where could things fail?
4. **List assumptions** - What are we assuming will always be true?
5. **Challenge assumptions** - What if those assumptions are wrong?

#### Example for Macro Nutrition Feature:

**Data Flow:**
```
User submits URL
  → Extract recipe (Gemini)
  → Parse ingredients
  → Fetch nutrition (API Ninjas)
  → Aggregate macros
  → Display to user
```

**Risk Points:**
1. **Gemini returns weird ingredient format** → Need `normalizeIngredient()` tests
2. **API Ninjas might be down** → Need retry/timeout tests
3. **API Ninjas might not recognize ingredient** → Need "unknown ingredient" test
4. **Network might be slow** → Need timeout tests
5. **User might have no API key** → Need config validation tests
6. **Math might be wrong** → Need aggregation tests

**Assumptions to Challenge:**
- ❌ "Ingredients are always in standard format" → Test non-standard formats
- ❌ "API always returns all fields" → Test missing fields
- ❌ "Network is always fast" → Test timeouts
- ❌ "All ingredients are recognized" → Test unknown ingredients

### Testing Pyramid Applied to This Feature

**Why 50% Unit Tests?**
- Fast to run (milliseconds)
- Easy to debug (small scope)
- Catch most bugs early
- Examples: `aggregateMacros`, `normalizeIngredient`

**Why 30% Component Tests?**
- Test user-facing behavior
- Verify UI logic
- Still relatively fast
- Examples: RecipeDisplay rendering, PDF export

**Why 15% Integration Tests?**
- Test API contracts
- Verify external dependencies work
- Slower but necessary
- Examples: API routes, API Ninjas calls

**Why only 5% E2E Tests?**
- Very slow (seconds per test)
- Fragile (break on UI changes)
- Expensive to maintain
- Use sparingly for critical paths
- Example: Full recipe extraction flow

## Test Pyramid
```
           /\
          /  \         E2E Tests (5%)
         /    \        - Full user flow with real API
        /------\
       /        \      Integration Tests (15%)
      /          \     - API route handlers
     /            \    - API Ninjas integration
    /--------------\
   /                \  Component Tests (30%)
  /                  \ - RecipeDisplay with macros
 /--------------------\- Storybook visual testing
/                      \
------------------------
  Unit Tests (50%)
  - Nutrition calculation logic
  - Error handling
  - Data transformation
```

## 1. Unit Tests

### 1.1 Nutrition Calculation (`lib/nutrition.test.ts`)

```typescript
// lib/nutrition.ts - function to test
export function aggregateMacros(apiResponses: NutritionResponse[]): MacroNutrition

// Tests:
describe('aggregateMacros', () => {
  test('sums calories from multiple ingredients', () => {
    // Given: 2 ingredients with known calories
    // When: aggregateMacros is called
    // Then: total calories = sum of both
  })

  test('sums protein, carbs, fat, fiber correctly', () => {
    // Given: 3 ingredients with macro data
    // When: aggregateMacros is called
    // Then: all macros are summed correctly
  })

  test('handles missing fiber values gracefully', () => {
    // Given: ingredients where some have fiber: 0
    // When: aggregateMacros is called
    // Then: fiber is calculated from available data
  })

  test('rounds values to 1 decimal place', () => {
    // Given: ingredients with precise decimal values
    // When: aggregateMacros is called
    // Then: results are rounded to 1 decimal
  })

  test('returns zero macros for empty array', () => {
    // Given: empty array []
    // When: aggregateMacros is called
    // Then: all values are 0
  })

  test('handles API Ninjas response format', () => {
    // Given: real API Ninjas response structure
    // When: aggregateMacros is called
    // Then: correctly extracts nutrition data
  })
})
```

### 1.2 Ingredient Parsing (`lib/ingredients.test.ts`)

```typescript
// lib/ingredients.ts
export function normalizeIngredient(ingredient: string): string

// Tests:
describe('normalizeIngredient', () => {
  test('preserves quantity and unit in ingredient', () => {
    // Given: "2 cups flour"
    // When: normalizeIngredient is called
    // Then: returns "2 cups flour"
  })

  test('handles ingredients without quantity', () => {
    // Given: "salt to taste"
    // When: normalizeIngredient is called
    // Then: returns "salt"
  })

  test('removes HTML tags from Gemini output', () => {
    // Given: "<strong>chicken breast</strong> (1 lb)"
    // When: normalizeIngredient is called
    // Then: returns "chicken breast 1 lb"
  })

  test('trims whitespace', () => {
    // Given: "  eggs  "
    // When: normalizeIngredient is called
    // Then: returns "eggs"
  })
})
```

### 1.3 Error Handling (`lib/api-client.test.ts`)

```typescript
// lib/api-client.ts
export async function fetchNutrition(ingredient: string): Promise<NutritionResponse>

// Tests:
describe('fetchNutrition error handling', () => {
  test('retries on network failure', async () => {
    // Given: API Ninjas returns network error
    // When: fetchNutrition is called
    // Then: retries 3 times before failing
  })

  test('handles 429 rate limit gracefully', async () => {
    // Given: API returns 429 status
    // When: fetchNutrition is called
    // Then: throws RateLimitError with retry-after
  })

  test('handles unknown ingredient (empty response)', async () => {
    // Given: API returns []
    // When: fetchNutrition is called
    // Then: returns null without throwing
  })

  test('validates API key exists', async () => {
    // Given: API_NINJAS_KEY is not set
    // When: fetchNutrition is called
    // Then: throws ConfigurationError
  })

  test('times out after 10 seconds', async () => {
    // Given: API takes > 10 seconds to respond
    // When: fetchNutrition is called
    // Then: throws TimeoutError
  })
})
```

## 2. Integration Tests

### 2.1 API Route: `/api/calculate-macros` (`app/api/calculate-macros/route.test.ts`)

```typescript
describe('POST /api/calculate-macros', () => {
  test('returns aggregated macros for valid ingredients', async () => {
    // Given: ["2 cups flour", "1 lb chicken"]
    // When: POST to /api/calculate-macros
    // Then: returns macros object with totals
  })

  test('makes parallel requests to API Ninjas', async () => {
    // Given: 5 ingredients
    // When: POST to /api/calculate-macros
    // Then: all 5 API calls happen in parallel (Promise.all)
  })

  test('returns 400 for empty ingredients array', async () => {
    // Given: { ingredients: [] }
    // When: POST to /api/calculate-macros
    // Then: 400 status with error message
  })

  test('returns 400 for invalid request body', async () => {
    // Given: { foo: "bar" }
    // When: POST to /api/calculate-macros
    // Then: 400 status with validation error
  })

  test('returns 500 when API_NINJAS_KEY is missing', async () => {
    // Given: env var not set
    // When: POST to /api/calculate-macros
    // Then: 500 with configuration error
  })

  test('handles partial failures gracefully', async () => {
    // Given: 3 ingredients, 1 fails to fetch
    // When: POST to /api/calculate-macros
    // Then: returns macros from 2 successful ingredients
  })

  test('includes ingredient breakdown in response', async () => {
    // Given: ["flour", "eggs"]
    // When: POST to /api/calculate-macros
    // Then: response includes per-ingredient nutrition
  })
})
```

### 2.2 Modified Route: `/api/extract-recipe` (`app/api/extract-recipe/route.test.ts`)

```typescript
describe('POST /api/extract-recipe with macros', () => {
  test('calls calculate-macros after recipe extraction', async () => {
    // Given: valid TikTok URL
    // When: POST to /api/extract-recipe
    // Then: internal call to calculate-macros is made
  })

  test('appends macros to recipe object', async () => {
    // Given: recipe with 5 ingredients
    // When: POST to /api/extract-recipe
    // Then: response includes recipe.macros field
  })

  test('continues without macros if calculation fails', async () => {
    // Given: calculate-macros returns error
    // When: POST to /api/extract-recipe
    // Then: recipe is returned without macros field
  })

  test('handles timeout in macro calculation', async () => {
    // Given: calculate-macros takes > 10 seconds
    // When: POST to /api/extract-recipe
    // Then: recipe returns without macros, no error thrown
  })
})
```

### 2.3 API Ninjas Integration (`lib/api-ninjas.integration.test.ts`)

```typescript
describe('API Ninjas Integration', () => {
  // Uses real API with test key

  test('fetches nutrition for simple ingredient', async () => {
    // Given: "chicken breast"
    // When: call API Ninjas
    // Then: returns object with calories, protein, etc.
  })

  test('handles quantity parsing', async () => {
    // Given: "2 cups flour"
    // When: call API Ninjas
    // Then: nutrition data is scaled to quantity
  })

  test('handles unknown ingredient', async () => {
    // Given: "xyzabc123nonexistent"
    // When: call API Ninjas
    // Then: returns empty array []
  })
})
```

## 3. Component Tests

### 3.1 RecipeDisplay with Macros (`app/components/RecipeDisplay.test.tsx`)

```typescript
import { render, screen } from '@testing-library/react'
import RecipeDisplay from './RecipeDisplay'

describe('RecipeDisplay with macros', () => {
  const mockRecipeWithMacros = {
    title: "Test Recipe",
    ingredients: ["flour", "eggs"],
    instructions: ["Mix", "Bake"],
    cookTime: "30 min",
    servings: "4",
    macros: {
      calories: 450,
      protein: 12,
      carbs: 60,
      fat: 8,
      fiber: 3
    }
  }

  test('renders macro nutrition section when macros present', () => {
    render(<RecipeDisplay recipe={mockRecipeWithMacros} />)
    expect(screen.getByText(/450 cal/i)).toBeInTheDocument()
    expect(screen.getByText(/12g protein/i)).toBeInTheDocument()
  })

  test('does not render macros section when macros missing', () => {
    const recipeWithoutMacros = { ...mockRecipeWithMacros, macros: undefined }
    render(<RecipeDisplay recipe={recipeWithoutMacros} />)
    expect(screen.queryByText(/cal/i)).not.toBeInTheDocument()
  })

  test('formats macro values correctly', () => {
    render(<RecipeDisplay recipe={mockRecipeWithMacros} />)
    // Calories: whole number, Macros: 1 decimal place
    expect(screen.getByText('450 cal')).toBeInTheDocument()
    expect(screen.getByText('12.0g')).toBeInTheDocument()
  })

  test('includes macros in PDF export', () => {
    // Mock jsPDF
    // Render component, trigger PDF export
    // Verify macros section is added to PDF
  })
})
```

### 3.2 Storybook Visual Testing

```typescript
// stories/RecipeDisplay.stories.tsx

export const WithMacros: Story = {
  args: {
    recipe: {
      title: "Grilled Chicken with Vegetables",
      description: "A healthy high-protein meal",
      ingredients: [
        "1 lb chicken breast",
        "2 cups broccoli",
        "1 tbsp olive oil",
        "salt and pepper to taste"
      ],
      instructions: [
        "Season <strong>chicken breast</strong> (1 lb) with salt and pepper",
        "Heat <strong>olive oil</strong> (1 tbsp) in pan",
        "Grill chicken for 6-8 minutes per side",
        "Steam <strong>broccoli</strong> (2 cups) for 5 minutes",
        "Serve hot"
      ],
      cookTime: "25 minutes",
      servings: "2 servings",
      coverImage: "https://example.com/cover.jpg",
      macros: {
        calories: 580,
        protein: 65,
        carbs: 22,
        fat: 24,
        fiber: 8
      }
    }
  }
}

export const WithoutMacros: Story = {
  args: {
    recipe: {
      // Same as above but no macros field
    }
  }
}

export const MacrosError: Story = {
  args: {
    recipe: {
      // All fields present
      macrosError: "Unable to calculate nutrition data"
    }
  }
}
```

**Visual Regression Tests** (using Chromatic):
- Macro badges render correctly
- Responsive layout on mobile/tablet/desktop
- PDF export includes macros section
- Error state displays properly

## 4. End-to-End Tests

### 4.1 Full User Flow (`e2e/recipe-macros.spec.ts`)

```typescript
// Using Playwright
describe('Recipe extraction with macros', () => {
  test('extracts recipe with macro nutrition from TikTok URL', async ({ page }) => {
    // Given: user is on home page
    await page.goto('/')

    // When: user submits TikTok URL
    await page.fill('input[type="text"]', 'https://www.tiktok.com/@user/video/123')
    await page.click('button[type="submit"]')

    // Then: recipe displays with macro nutrition
    await expect(page.locator('text=Calories:')).toBeVisible()
    await expect(page.locator('text=Protein:')).toBeVisible()
    await expect(page.locator('text=Carbs:')).toBeVisible()
  })

  test('shows error when API Ninjas is down', async ({ page }) => {
    // Mock API Ninjas to return 500
    // Submit URL
    // Verify recipe shows without macros + error message
  })
})
```

## 5. Test Execution Plan

### Development Phase (Red-Green-Refactor)
```bash
# 1. Write unit tests first
npm run test lib/nutrition.test.ts -- --watch

# 2. Implement functions to pass tests
# Edit lib/nutrition.ts

# 3. Write integration tests
npm run test app/api/calculate-macros/route.test.ts

# 4. Implement API route
# Edit app/api/calculate-macros/route.ts

# 5. Write component tests
npm run test app/components/RecipeDisplay.test.tsx

# 6. Update component (already done)

# 7. Run all tests
npm run test

# 8. Visual regression testing
npm run storybook
# Then: npx chromatic --project-token=<token>
```

### CI/CD Pipeline
```yaml
# .github/workflows/test.yml
- Unit tests run on every commit
- Integration tests run on PR
- E2E tests run on merge to main
- Visual regression tests run on PR (Chromatic)
```

## 6. Test Coverage Goals
- **Unit tests**: 90% coverage
- **Integration tests**: 80% coverage
- **Component tests**: 85% coverage
- **E2E tests**: Critical paths only

## 7. Mocking Strategy

### API Ninjas Responses
```typescript
// __mocks__/api-ninjas-responses.ts
export const mockFlourNutrition = {
  name: "flour",
  calories: 455,
  serving_size_g: 125,
  fat_total_g: 1.2,
  protein_g: 12.9,
  carbohydrates_total_g: 95.4,
  fiber_g: 3.4
}

export const mockChickenNutrition = {
  name: "chicken breast",
  calories: 165,
  serving_size_g: 100,
  fat_total_g: 3.6,
  protein_g: 31,
  carbohydrates_total_g: 0,
  fiber_g: 0
}
```

### Test Fixtures
```typescript
// __fixtures__/recipes.ts
export const recipeWithMacros = { /* ... */ }
export const recipeWithoutMacros = { /* ... */ }
export const recipeWithManyIngredients = { /* ... */ }
```

## 8. Performance Testing

### Load Testing
```typescript
test('calculates macros for 20 ingredients in < 5 seconds', async () => {
  const ingredients = Array(20).fill("chicken breast")
  const start = Date.now()
  await calculateMacros(ingredients)
  const duration = Date.now() - start
  expect(duration).toBeLessThan(5000)
})
```

### Rate Limit Testing
```typescript
test('handles rate limit gracefully', async () => {
  // Mock 429 response from API Ninjas
  // Verify exponential backoff retry logic
  // Verify error message to user
})
```

## 9. Accessibility Testing

```typescript
// Using @storybook/addon-a11y
test('macro nutrition section is accessible', () => {
  // Verify ARIA labels
  // Verify keyboard navigation
  // Verify screen reader compatibility
})
```

## 10. Test Data Management

**Development**: Use mock responses from `__mocks__/`
**Integration**: Use API Ninjas test API key (free tier)
**E2E**: Use real API with dedicated test account
**CI/CD**: Use environment variable `API_NINJAS_TEST_KEY`

## Success Criteria
- [ ] All unit tests pass (90% coverage)
- [ ] All integration tests pass (80% coverage)
- [ ] All component tests pass (85% coverage)
- [ ] E2E tests pass for critical user flows
- [ ] Storybook visual regression tests pass
- [ ] No performance regressions (< 2s added load time)
- [ ] No accessibility violations in Storybook a11y addon
