//
//  RecipesListRouter.swift
//  RecipeBookViper
//
//  Created by Sadika Tabassum on 6/10/25.
//

import SwiftUI
import UIKit

final class RecipesListRouter: RecipesListRouterProtocol { // The main class definition
    weak var navigation: UINavigationController?
    private var repo: RecipeRepository?
    
    // MARK: - RecipesListRouterProtocol implementation
    
    // Required by protocol
    static func buildList(repo: RecipeRepository, nav: UINavigationController) -> UIViewController {
        let interactor = RecipesListInteractor(repo: repo)
        let presenter  = RecipesListPresenter(repo: repo)
        let router     = RecipesListRouter()
        router.navigation = nav
        router.repo = repo
        
        // The view adapter is used here to bridge SwiftUI to the presenter
        let view = RecipesListView(controller: presenter)
        let vc   = UIHostingController(rootView: view)
        
        presenter.view       = vc.viperView
        presenter.interactor = interactor
        presenter.router     = router
        interactor.presenter = presenter
        return vc
    }
    
    // Required by protocol
    func routeToEditor(onSaved: @escaping (Recipe) -> Void) {
        // PASS THE SHARED REPOSITORY
        guard let repo = self.repo else { fatalError("Repository not set") }
        let vc = RecipeEditorRouter.build(repo: repo, editing: nil, onSaved: onSaved) // <-- Pass the repo
        navigation?.present(UINavigationController(rootViewController: vc), animated: true)
    }
    
    // Required by protocol
    func routeToDetail(recipe: Recipe, onUpdated: @escaping (Recipe) -> Void) {
        
        // 1. Safely unwrap the stored repository
        guard let repo = self.repo else { fatalError("Repository not set") }
        
        // 2. FIX: Provide the required 'repo' argument
        let vc = RecipeDetailRouter.build(
            recipe: recipe,
            onUpdated: onUpdated,
            nav: navigation!,
            repo: repo // <-- ADD THIS ARGUMENT
        )
        
        navigation?.pushViewController(vc, animated: true)
    }
}
