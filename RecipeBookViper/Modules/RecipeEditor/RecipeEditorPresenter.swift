

import Foundation

final class RecipeEditorPresenter: RecipeEditorPresenterProtocol {
    weak var view: RecipeEditorViewProtocol?
    var interactor: RecipeEditorInteractorProtocol?
    var router: RecipeEditorRouterProtocol?
    var onSaved: ((Recipe?) -> Void)?


    func viewDidLoad() { view?.fill(with: interactor?.initialRecipe()) }
    
    func saveRecipeChanges() {
        if let updatedRecipe = interactor?.initialRecipe() {
            onSaved?(updatedRecipe)  
        }
    }

    func save(title: String, category: String?, ingredients: String, instructions: String, photoData: Data?) {
        var r = interactor?.initialRecipe() ?? Recipe(title: title, ingredients: ingredients, instructions: instructions)
        r.title = title
        r.ingredients = ingredients
        r.instructions = instructions
        r.photoData = photoData
        
        interactor?.save(r)  // Save the recipe to the repository
        view?.dismiss()      // Dismiss the editor
        router?.close(saved: r)  // Close the editor and return the saved recipe
    }

    
    func cancel() {
           
            router?.close(saved: nil)
        }
}
