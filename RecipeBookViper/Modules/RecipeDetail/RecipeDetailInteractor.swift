//
//  RecipeDetailInteractor.swift
//  RecipeBookViper
//
//  Created by Sadika Tabassum on 6/10/25.
//

import Foundation

final class RecipeDetailInteractor: RecipeDetailInteractorProtocol {
    weak var presenter: RecipeDetailPresenter?
    private let repo: RecipeRepository
    var recipe: Recipe

    init(repo: RecipeRepository, recipe: Recipe) {
        self.repo = repo
        self.recipe = recipe
    }
    func update(updatedRecipe: Recipe) { // Ensure this signature is used
        self.recipe = updatedRecipe // Update the interactor's stored recipe [cite: 99, 100]
        repo.update(updatedRecipe)  // Update the repository [cite: 101, 102]
        presenter?.view?.show(updatedRecipe) // Tell the view to refresh with the new data [cite: 103]
    }
    func updateRecipe(_ updatedRecipe: Recipe) {
         self.recipe = updatedRecipe           // Update the interactor's stored recipe
         repo.update(updatedRecipe)            // Update the repository
         presenter?.view?.show(updatedRecipe)  // Tell the view to refresh with the new data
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
