

import Foundation

final class RecipeDetailPresenter: RecipeDetailPresenterProtocol {
    weak var view: RecipeDetailViewProtocol?
    var interactor: RecipeDetailInteractorProtocol?
    var router: RecipeDetailRouterProtocol?

    func viewDidLoad() { interactor?.load() }
    func toggleFavorite() { interactor?.toggleFavorite() }
    func shareTapped() { /* build share payload and ask router */ }
  
    
    
    func editTapped() {
        guard let currentRecipe = interactor?.recipe else { return }

        router?.presentEditor(for: currentRecipe, onSaved: { [weak self] updatedRecipe in
            
            self?.interactor?.update(updatedRecipe: updatedRecipe)
        })
    }
}

