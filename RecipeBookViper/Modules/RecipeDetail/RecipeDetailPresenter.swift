//
//  RecipeDetailPresenter.swift
//  RecipeBookViper
//
//  Created by Sadika Tabassum on 6/10/25.
//

import Foundation

final class RecipeDetailPresenter: RecipeDetailPresenterProtocol {
    weak var view: RecipeDetailViewProtocol?
    var interactor: RecipeDetailInteractorProtocol?
    var router: RecipeDetailRouterProtocol?

    func viewDidLoad() { interactor?.load() }
    func toggleFavorite() { interactor?.toggleFavorite() }
    func shareTapped() { /* build share payload and ask router */ }
  
    
    
    func editTapped() {
        // FIX 1: Access the current recipe from the Interactor [cite: 120, 121]
        guard let currentRecipe = interactor?.recipe else { return }

        // FIX 2: Call the router to present the editor [cite: 122, 123]
        router?.presentEditor(for: currentRecipe, onSaved: { [weak self] updatedRecipe in
            // When the editor returns a saved recipe, tell the interactor to update. [cite: 124]
            // The interactor should update the recipe and then tell the view to show the updated version. [cite: 125]
            self?.interactor?.update(updatedRecipe: updatedRecipe) // Use the new method signature
        })
    }
}

