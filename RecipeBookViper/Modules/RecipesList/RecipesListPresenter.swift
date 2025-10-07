//
//  RecipesListPresenter.swift
//  RecipeBookViper
//
//  Created by Sadika Tabassum on 6/10/25.
//

import Foundation

final class RecipesListPresenter: RecipesListPresenterProtocol {
    weak var view: RecipesListViewProtocol?
    var interactor: RecipesListInteractorProtocol?
    var router: RecipesListRouterProtocol?
    var repo: RecipeRepository
    
    init(repo: RecipeRepository) {  // Update the initializer to accept the repo
          self.repo = repo
      }
    func viewDidLoad() { interactor?.loadRecipes() }
    
    
    
    func didTapAdd() {
            router?.routeToEditor { [weak self] newRecipe in
                guard let self = self else { return }
                
                // FIX 3: Delegate the add operation to the interactor
                self.interactor?.addRecipe(newRecipe)
                
                // NOTE: The loadRecipes() call is now handled inside the interactor's addRecipe method,
                // but calling it here is also safe if the interactor didn't do it.
                // self.interactor?.loadRecipes() // This line is now redundant if interactor calls it.
            }
        }


    func didSelectRecipe(id: UUID) {
       
        interactor?.fetchRecipe(id: id)
        
       
    }
    
    func didLoadSingleRecipe(_ recipe: Recipe) {
        router?.routeToDetail(recipe: recipe, onUpdated: { [weak self] updatedRecipe in
                 guard let self = self else { return }
            
            self.interactor?.loadRecipes()         })
    }
    
    func didDeleteRecipe(id: UUID) { interactor?.deleteRecipe(id: id) }
    func applySearch(_ text: String) { interactor?.searchRecipes(text) }
    func applySort(by: RecipesListSort) { interactor?.sortRecipes(by) }

  
    func didLoadRecipes(_ items: [Recipe]) {
        view?.displayRecipes(items)
    }
    
   
}
