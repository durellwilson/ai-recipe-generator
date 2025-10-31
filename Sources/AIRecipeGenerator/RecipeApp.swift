import SwiftUI
import SwiftData

@main
struct RecipeApp: App {
    var body: some Scene {
        WindowGroup {
            RecipeListView()
        }
        .modelContainer(for: [Recipe.self, Ingredient.self])
    }
}

struct RecipeListView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \Recipe.createdAt, order: .reverse) private var recipes: [Recipe]
    @State private var showGenerator = false
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(recipes) { recipe in
                    RecipeCard(recipe: recipe)
                }
                .onDelete(perform: delete)
            }
            .navigationTitle("🍳 AI Recipes")
            .toolbar {
                Button("Generate", systemImage: "sparkles") {
                    showGenerator = true
                }
            }
            .sheet(isPresented: $showGenerator) {
                RecipeGeneratorView()
            }
        }
    }
    
    private func delete(_ indexSet: IndexSet) {
        for index in indexSet {
            context.delete(recipes[index])
        }
    }
}

struct RecipeCard: View {
    let recipe: Recipe
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(recipe.emoji)
                    .font(.largeTitle)
                Text(recipe.name)
                    .font(.headline)
                Spacer()
                Text("\(recipe.cookTime) min")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            
            Text(recipe.cuisine)
                .font(.caption)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(.blue.opacity(0.1))
                .cornerRadius(4)
            
            Text(recipe.description)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .lineLimit(2)
        }
        .padding(.vertical, 4)
    }
}

struct RecipeGeneratorView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @State private var ingredients = ""
    @State private var cuisine = "Italian"
    @State private var isGenerating = false
    @State private var generatedRecipe: Recipe?
    
    let cuisines = ["Italian", "Mexican", "Asian", "American", "Mediterranean"]
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Ingredients") {
                    TextField("Enter ingredients (comma separated)", text: $ingredients, axis: .vertical)
                        .lineLimit(3...6)
                }
                
                Section("Cuisine") {
                    Picker("Style", selection: $cuisine) {
                        ForEach(cuisines, id: \.self) { cuisine in
                            Text(cuisine).tag(cuisine)
                        }
                    }
                    .pickerStyle(.segmented)
                }
                
                if let recipe = generatedRecipe {
                    Section("Generated Recipe") {
                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                Text(recipe.emoji)
                                    .font(.largeTitle)
                                VStack(alignment: .leading) {
                                    Text(recipe.name)
                                        .font(.headline)
                                    Text(recipe.cuisine)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                            }
                            
                            Text(recipe.description)
                                .font(.subheadline)
                            
                            Button("Save Recipe") {
                                context.insert(recipe)
                                dismiss()
                            }
                            .buttonStyle(.borderedProminent)
                        }
                    }
                }
            }
            .navigationTitle("Generate Recipe")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .primaryAction) {
                    Button("Generate") {
                        Task { await generate() }
                    }
                    .disabled(ingredients.isEmpty || isGenerating)
                }
            }
        }
    }
    
    private func generate() async {
        isGenerating = true
        defer { isGenerating = false }
        
        // Simulate AI generation
        try? await Task.sleep(for: .seconds(1))
        
        let ingredientList = ingredients.split(separator: ",").map { String($0.trimmingCharacters(in: .whitespaces)) }
        
        generatedRecipe = Recipe(
            name: "\(cuisine) \(ingredientList.first ?? "Delight")",
            description: "A delicious \(cuisine.lowercased()) dish featuring \(ingredientList.joined(separator: ", "))",
            cuisine: cuisine,
            cookTime: Int.random(in: 20...60),
            emoji: ["🍝", "🌮", "🍜", "🍔", "🥗"].randomElement()!,
            ingredients: ingredientList
        )
    }
}
