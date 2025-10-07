
import Foundation

final class RecipeDetailInteractor: RecipeDetailInteractorProtocol {
    weak var presenter: RecipeDetailPresenter?
    private let repo: RecipeRepository
    var recipe: Recipe

    init(repo: RecipeRepository, recipe: Recipe) {
        self.repo = repo
        self.recipe = recipe
    }
    func update(updatedRecipe: Recipe) {
        self.recipe = updatedRecipe
        repo.update(updatedRecipe)
        presenter?.view?.show(updatedRecipe)
    }
    func updateRecipe(_ updatedRecipe: Recipe) {
         self.recipe = updatedRecipe
         repo.update(updatedRecipe)            
         presenter?.view?.show(updatedRecipe)
     }

    func load() {
        presenter?.view?.show(recipe)
    }

    func toggleFavorite() {
        recipe.isFavorite.toggle()
        repo.update(recipe)
        presenter?.view?.show(recipe)
    }
}
