

import SwiftUI

final class RecipeEditorRouter: RecipeEditorRouterProtocol {
    weak var presenterVC: UIViewController?
    var onSaved: ((Recipe) -> Void)?

    static func build(repo: RecipeRepository,editing: Recipe? = nil,
                      onSaved: @escaping (Recipe) -> Void) -> UIViewController {
        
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

    func close(saved: Recipe?) {
        if let savedRecipe = saved {
            onSaved?(savedRecipe)
        }
        presenterVC?.dismiss(animated: true)
    }
}



