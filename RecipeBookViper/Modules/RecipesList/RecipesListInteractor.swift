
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
        let sortedAndFilteredItems = apply(items)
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
        loadRecipes()
    }

    func sortRecipes(_ by: RecipesListSort) {
        lastSort = by
        loadRecipes()
    }
    
    func addRecipe(_ recipe: Recipe) {
          repo.add(recipe)
          loadRecipes()
      }
    
    func updateRecipe(_ recipe: Recipe) {
        repo.update(recipe)
    }


    private func apply(_ items: [Recipe]) -> [Recipe] {
        let base = lastQuery.isEmpty ? items : repo.search(query: lastQuery)
        
        switch lastSort {
        case .titleAsc:  return base.sorted { $0.title.localizedCaseInsensitiveCompare($1.title) == .orderedAscending }
        case .titleDesc: return base.sorted { $0.title.localizedCaseInsensitiveCompare($1.title) == .orderedDescending }
        case .recent:    return base
        }
    }
}
