
import Foundation

public protocol RecipeRepository {
    func fetchAll() -> [Recipe]
    func search(query: String) -> [Recipe]
    func add(_ recipe: Recipe)
    func update(_ recipe: Recipe)
    func delete(id: UUID)
    func fetch(id: UUID) -> Recipe? 
}

