import Foundation
import SwiftData

@Model
final class Recipe {
    var id: UUID
    var name: String
    var description: String
    var cuisine: String
    var cookTime: Int
    var emoji: String
    var ingredients: [String]
    var createdAt: Date
    
    init(name: String, description: String, cuisine: String, cookTime: Int, emoji: String, ingredients: [String]) {
        self.id = UUID()
        self.name = name
        self.description = description
        self.cuisine = cuisine
        self.cookTime = cookTime
        self.emoji = emoji
        self.ingredients = ingredients
        self.createdAt = Date()
    }
}

@Model
final class Ingredient {
    var name: String
    var category: String
    
    init(name: String, category: String) {
        self.name = name
        self.category = category
    }
}
