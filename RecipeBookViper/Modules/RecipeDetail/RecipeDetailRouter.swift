

import SwiftUI

final class RecipeDetailRouter: RecipeDetailRouterProtocol  {
    weak var navigation: UINavigationController?
    private var repo: RecipeRepository?
    static func build(recipe: Recipe,
                      onUpdated: @escaping (Recipe) -> Void,
                      nav: UINavigationController,
                      repo: RecipeRepository) -> UIViewController{
        
        
        let interactor = RecipeDetailInteractor(repo: repo, recipe: recipe)
        let presenter  = RecipeDetailPresenter()
        let router     = RecipeDetailRouter()

        let viewAdapter = RecipeDetailAdapter()
        let view = RecipeDetailView(controller: presenter, adapter: viewAdapter)
        let vc = UIHostingController(rootView: view)
        
        
    
           presenter.view = vc.viperView
           presenter.interactor = interactor
           presenter.router = router
           interactor.presenter = presenter
        
        
        router.navigation = nav
        router.repo = repo

        return vc
    }
    
    
    
    func presentEditor(for recipe: Recipe, onSaved: @escaping (Recipe) -> Void) {
           
           guard let repo = self.repo else {
               fatalError("Repository not set in RecipeDetailRouter.")
           }
           
        
           let vc = RecipeEditorRouter.build(repo: repo, editing: recipe, onSaved: onSaved)

           navigation?.present(UINavigationController(rootViewController: vc), animated: true)
       }


    func presentShare(sheet: Any) { /* UIActivityViewController from vc */ }
    
    
    
    
}




