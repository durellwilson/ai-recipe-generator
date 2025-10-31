# 🍳 AI Recipe Generator

Learn SwiftUI + SwiftData by building an AI-powered recipe app!

## 🎯 What You'll Learn

### SwiftUI Concepts
- ✅ `@main` app structure
- ✅ NavigationStack
- ✅ List with delete
- ✅ Sheet presentation
- ✅ Form and Picker
- ✅ Toolbar buttons

### SwiftData
- ✅ `@Model` macro
- ✅ `@Query` for fetching
- ✅ ModelContext for CRUD
- ✅ Relationships
- ✅ Sorting

### Async/Await
- ✅ Task for async work
- ✅ Task.sleep for delays
- ✅ @State with async

## 🚀 Features

- Generate recipes from ingredients
- Choose cuisine style
- Save favorites
- SwiftData persistence
- Beautiful emoji UI

## 📖 Step-by-Step Tutorial

### Step 1: Models (5 min)
```swift
@Model
final class Recipe {
    var name: String
    var ingredients: [String]
    var createdAt: Date
}
```

**Learn**: SwiftData models with `@Model` macro

### Step 2: List View (10 min)
```swift
@Query private var recipes: [Recipe]

List(recipes) { recipe in
    RecipeCard(recipe: recipe)
}
```

**Learn**: `@Query` for automatic fetching

### Step 3: Generator (15 min)
```swift
Task {
    let recipe = await generateRecipe(ingredients)
    context.insert(recipe)
}
```

**Learn**: Async operations with Task

### Step 4: Polish (10 min)
- Add emojis
- Style cards
- Add animations

**Total Time**: 40 minutes

## 🎨 Customization Ideas

### Beginner
- Add more cuisines
- Change emoji set
- Add difficulty levels

### Intermediate
- Integrate real AI API
- Add photos
- Share recipes

### Advanced
- CoreML for suggestions
- HealthKit nutrition
- Widget for daily recipe

## 🏆 Challenge

Build these features:
1. ⭐ Favorite recipes
2. 🔍 Search by ingredient
3. ⏱️ Timer for cooking
4. 📸 Add photos
5. 🤝 Share with friends

## 📚 Concepts Covered

- SwiftUI views and modifiers
- SwiftData persistence
- Navigation patterns
- Form handling
- Async/await
- State management

## 🎓 Next Steps

After completing this:
- Try [Habit Tracker](../habit-tracker)
- Build [Expense Splitter](../expense-splitter)
- Create your own app!

---

**Learn by building. One recipe at a time.** 🍳
