

import Foundation

final class RecipesListPresenter: RecipesListPresenterProtocol {
    weak var view: RecipesListViewProtocol?
    var interactor: RecipesListInteractorProtocol?
    var router: RecipesListRouterProtocol?
    var repo: RecipeRepository
    
    
    
    init(repo: RecipeRepository) {  
          self.repo = repo
      }
    func viewDidLoad() { interactor?.loadRecipes() }
    
    
    
    func didTapAdd() {
         
            router?.routeToEditor { [weak self] savedRecipe in
                guard let self = self else { return }

                print("Recipe added/updated. Reloading list.")
                self.interactor?.loadRecipes()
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
