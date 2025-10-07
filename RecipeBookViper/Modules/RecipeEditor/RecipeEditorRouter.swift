//
//  RecipeEditorRouter.swift
//  RecipeBookViper
//
//  Created by Sadika Tabassum on 6/10/25.
//

import SwiftUI

final class RecipeEditorRouter: RecipeEditorRouterProtocol {
    weak var presenterVC: UIViewController?
    var onSaved: ((Recipe) -> Void)?   // or (() -> Void)? if you chose Option A

    static func build(repo: RecipeRepository,editing: Recipe? = nil,
                      onSaved: @escaping (Recipe) -> Void) -> UIViewController {  // or () -> Void
        
        let interactor = RecipeEditorInteractor(repo: repo, editing: editing)
        let presenter = RecipeEditorPresenter()
        let router = RecipeEditorRouter()

        let view = RecipeEditorView(controller: presenter)
        let vc = UIHostingController(rootView: view)

        presenter.view = vc.viperView
        presenter.interactor = interactor
        presenter.router = router

        router.presenterVC = vc
        router.onSaved = onSaved

        return vc
    }

    func close(saved: Recipe?) { // FIX Implement the new signature
        if let savedRecipe = saved { // [cite: 267]
            onSaved?(savedRecipe) // CRITICAL FIX Execute the closure with the saved recipe [cite: 268]
        }
        presenterVC?.dismiss(animated: true) // [cite: 269]
    }
}



