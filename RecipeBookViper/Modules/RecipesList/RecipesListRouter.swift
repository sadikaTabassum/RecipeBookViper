

import SwiftUI
import UIKit

final class RecipesListRouter: RecipesListRouterProtocol {
    weak var navigation: UINavigationController?
    private var repo: RecipeRepository?
    
    
    static func buildList(repo: RecipeRepository, nav: UINavigationController) -> UIViewController {
        let interactor = RecipesListInteractor(repo: repo)
        let presenter  = RecipesListPresenter(repo: repo)
        let router     = RecipesListRouter()
        router.navigation = nav
        router.repo = repo
        
        let view = RecipesListView(controller: presenter)
        let vc   = UIHostingController(rootView: view)
        
        presenter.view       = vc.viperView
        presenter.interactor = interactor
        presenter.router     = router
        interactor.presenter = presenter
        return vc
    }
    
    func routeToEditor(onSaved: @escaping (Recipe) -> Void) {
        // PASS THE SHARED REPOSITORY
        guard let repo = self.repo else { fatalError("Repository not set") }
        let vc = RecipeEditorRouter.build(repo: repo, editing: nil, onSaved: onSaved) // <-- Pass the repo
        navigation?.present(UINavigationController(rootViewController: vc), animated: true)
    }
    
    
    func routeToDetail(recipe: Recipe, onUpdated: @escaping (Recipe) -> Void) {
        
        guard let repo = self.repo else { fatalError("Repository not set") }
        
        let vc = RecipeDetailRouter.build(
            recipe: recipe,
            onUpdated: onUpdated,
            nav: navigation!,
            repo: repo
        )
        
        navigation?.pushViewController(vc, animated: true)
    }
}
