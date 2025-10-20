# Feature Spec: Recipe Display with Macro Nutrition

## Overview
Add macro nutrition estimation to the TikTok Recipe Bot by integrating API Ninjas Nutrition API. This enhances the existing `RecipeDisplay` component with calculated nutritional information.

## Story Variant
**Storybook Story**: `stories/components-recipedisplay--with-macros`

This is a variant of the existing RecipeDisplay component that demonstrates the component with the `macros` field populated.

## User Story
As a health-conscious user, I want to see estimated macro nutrition information (calories, protein, carbs, fat, fiber) for recipes extracted from TikTok videos, so I can make informed decisions about my meals.

## Technical Requirements

### 1. API Integration
- **Service**: API Ninjas Nutrition API
- **Endpoint**: `https://api.api-ninjas.com/v1/nutrition`
- **Authentication**: API key via `X-Api-Key` header
- **Environment Variable**: `API_NINJAS_KEY`

### 2. Backend Changes

#### New API Route: `/api/calculate-macros`
**Purpose**: Calculate total macro nutrition from a list of ingredients

**Request**:
```typescript
POST /api/calculate-macros
{
  "ingredients": string[] // e.g., ["2 cups flour", "1 lb chicken breast"]
}
```

**Response**:
```typescript
{
  "macros": {
    "calories": number,
    "protein": number,    // grams
    "carbs": number,      // grams
    "fat": number,        // grams
    "fiber": number       // grams (optional)
  },
  "ingredientBreakdown": Array<{
    "ingredient": string,
    "calories": number,
    "protein_g": number,
    "carbohydrates_total_g": number,
    "fat_total_g": number,
    "fiber_g": number
  }>
}
```

**Error Handling**:
- Missing API key → 500 error with clear message
- API rate limit exceeded → 429 error with retry message
- Invalid ingredient format → 400 error with validation details
- API Ninjas service error → 502 error with fallback behavior

#### Modification to `/api/extract-recipe`
**Current**: Returns recipe without macros
**Updated**: After extracting recipe, call `/api/calculate-macros` with ingredients and append macros to response

**Updated Response**:
```typescript
{
  "recipe": {
    "title": string,
    "description": string,
    "ingredients": string[],
    "instructions": string[],
    "cookTime": string,
    "servings": string,
    "coverImage": string,
    "macros": {
      "calories": number,
      "protein": number,
      "carbs": number,
      "fat": number,
      "fiber": number
    }
  }
}
```

### 3. Frontend Changes

#### RecipeDisplay Component
**Current State**: Already has `macros?: MacroNutrition` interface and rendering logic (lines 157-198 for PDF, 392-409 for web display)

**No changes needed** - component already supports macros display

#### Type Definitions
**Current**:
```typescript
interface MacroNutrition {
  calories: number;
  protein: number;
  carbs: number;
  fat: number;
  fiber?: number;
}
```

**No changes needed** - types already defined

### 4. Data Flow
1. User submits TikTok URL
2. `/api/extract-recipe` fetches video and extracts recipe (existing)
3. `/api/extract-recipe` calls `/api/calculate-macros` with extracted ingredients (new)
4. `/api/calculate-macros` makes parallel requests to API Ninjas for each ingredient (new)
5. `/api/calculate-macros` aggregates nutrition data and returns totals (new)
6. `/api/extract-recipe` appends macros to recipe object and returns to frontend (new)
7. `RecipeDisplay` component renders macros (existing)

### 5. Performance Considerations
- **Parallel API Calls**: Use `Promise.all()` to fetch nutrition for all ingredients simultaneously
- **Timeout**: Set 10-second timeout for API Ninjas requests
- **Caching**: Consider caching common ingredients (future enhancement)
- **Rate Limiting**: Handle API Ninjas rate limits gracefully

### 6. Edge Cases
- **Unknown ingredients**: API Ninjas returns empty array → show "Nutrition data unavailable"
- **Partial data**: Some ingredients succeed, others fail → calculate from available data, show warning
- **No ingredients**: Empty ingredients array → skip macro calculation
- **Ambiguous ingredients**: "salt to taste" → API Ninjas will estimate, may be inaccurate
- **API down**: Network error → show recipe without macros, display error toast

### 7. Accuracy Disclaimer
Display disclaimer in UI: "Nutrition estimates are approximate and based on standard ingredients. Actual values may vary."

## Design Requirements
- Follow existing RecipeDisplay component styling
- Use shadcn/ui components where applicable
- Maintain responsive design (mobile-first)
- Match existing color scheme and typography
- Display macros inline with cook time and servings (already implemented)

## Success Criteria
- [ ] API Ninjas integration works with valid API key
- [ ] Macros display correctly for recipes with 1-20 ingredients
- [ ] Error states show helpful messages to users
- [ ] Storybook story `with-macros` renders component with sample macro data
- [ ] PDF export includes macro nutrition section
- [ ] Page load time increases by < 2 seconds
- [ ] All tests pass (unit, integration, component, E2E)

## Out of Scope (Future Enhancements)
- Ingredient caching
- User-editable ingredient quantities
- Micronutrient display (vitamins, minerals)
- Alternative nutrition API fallback
- Per-serving macro breakdown
