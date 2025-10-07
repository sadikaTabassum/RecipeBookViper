// RecipesListInteractor.swift

import Foundation
import UIKit






final class RecipesListInteractor: RecipesListInteractorProtocol {
    weak var presenter: RecipesListPresenterProtocol?
       private let repo: RecipeRepository
    private var lastSort: RecipesListSort = .recent
    private var lastQuery: String = ""

    init(repo: RecipeRepository) { self.repo = repo }

    func loadRecipes() {
        let items = repo.fetchAll()
        print("Fetched recipes: \(items)") 
        let sortedAndFilteredItems = apply(items) // CRITICAL FIX: Apply sorting and filtering
        presenter?.didLoadRecipes(sortedAndFilteredItems)
    }
    
    
    func fetchRecipe(id: UUID) {
       
        if let recipe = repo.fetch(id: id) {
            presenter?.didLoadSingleRecipe(recipe)
        }
    }
      
    func deleteRecipe(id: UUID) {
        repo.delete(id: id)
        loadRecipes()
    }

    func searchRecipes(_ text: String) {
        lastQuery = text
        loadRecipes() // CRITICAL FIX: Use the updated loadRecipes()
    }

    func sortRecipes(_ by: RecipesListSort) {
        lastSort = by
        loadRecipes() // CRITICAL FIX: Use the updated loadRecipes()
    }
    
    func addRecipe(_ recipe: Recipe) { // <--- ADD THIS METHOD
          repo.add(recipe)
          loadRecipes() // Reload the list to display the new recipe
      }

    private func apply(_ items: [Recipe]) -> [Recipe] {
        // Only call repo.search if a query exists
        let base = lastQuery.isEmpty ? items : repo.search(query: lastQuery)
        
        switch lastSort {
        case .titleAsc:  return base.sorted { $0.title.localizedCaseInsensitiveCompare($1.title) == .orderedAscending }
        case .titleDesc: return base.sorted { $0.title.localizedCaseInsensitiveCompare($1.title) == .orderedDescending }
        case .recent:    return base
        }
    }
}
