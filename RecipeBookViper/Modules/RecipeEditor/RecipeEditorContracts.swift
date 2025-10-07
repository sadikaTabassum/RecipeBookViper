

import Foundation

protocol RecipeEditorViewProtocol: AnyObject {
    func fill(with recipe: Recipe?)
    func dismiss()
}

protocol RecipeEditorPresenterProtocol: AnyObject {
    func viewDidLoad()
    func save(title: String, category: String?, ingredients: String, instructions: String, photoData: Data?)
    func cancel()
}

protocol RecipeEditorInteractorProtocol: AnyObject {
    func initialRecipe() -> Recipe?
    func save(_ recipe: Recipe)
    
}

protocol RecipeEditorRouterProtocol: AnyObject {
    func close(saved: Recipe?) 
}
