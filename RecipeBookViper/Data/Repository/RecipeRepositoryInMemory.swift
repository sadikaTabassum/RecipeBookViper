//
//  RecipeRepositoryInMemory.swift
//  RecipeBookViper
//
//  Created by Sadika Tabassum on 6/10/25.
//

 
import Foundation

final class RecipeRepositoryInMemory: RecipeRepository{
    private var store: [Recipe] = [
        Recipe(title: "Pasta", ingredients: "Pasta, water, salt, pesto", instructions: "Boil, mix, serve"),
        Recipe(title: "Chicken Fry", ingredients: "Chicken, oil, salt, pepper", instructions: "Season, fry")
    ]

    func fetchAll() -> [Recipe] { store }

    func search(query: String) -> [Recipe] {
        let q = query.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !q.isEmpty else { return store }
        return store.filter { $0.title.lowercased().contains(q) || $0.ingredients.lowercased().contains(q) }
    }
    func add(_ recipe: Recipe) {
        store.append(recipe)
        print("Recipe added to store: \(recipe.title)")  // Debugging line
    }
    
    func fetch(id: UUID) -> Recipe? {
            return store.first { $0.id == id }
        }

    func update(_ recipe: Recipe) {
        if let i = store.firstIndex(where: { $0.id == recipe.id }) { store[i] = recipe }
    }

    func delete(id: UUID) { store.removeAll { $0.id == id } }
}
