//
//  RecipesListContracts.swift
//  RecipeBookViper
//
//  Created by Sadika Tabassum on 6/10/25.
//

import Foundation
import UIKit

protocol RecipesListViewProtocol: AnyObject {
    func displayRecipes(_ items: [Recipe])
}

protocol RecipesListPresenterProtocol: AnyObject {
    // View -> Presenter
    func viewDidLoad()
    func didTapAdd()
    func didSelectRecipe(id: UUID)
    func didDeleteRecipe(id: UUID)
    func applySearch(_ text: String)
    func applySort(by: RecipesListSort)

    // Interactor -> Presenter
    func didLoadRecipes(_ items: [Recipe])
    func didLoadSingleRecipe(_ recipe: Recipe)
    
    
}

protocol RecipesListInteractorProtocol: AnyObject {
    func loadRecipes()
    func deleteRecipe(id: UUID)
    func searchRecipes(_ text: String)
    func sortRecipes(_ by: RecipesListSort)
    func addRecipe(_ recipe: Recipe)
    func fetchRecipe(id: UUID)
    
}




protocol RecipesListRouterProtocol: AnyObject {
    static func buildList(repo: RecipeRepository, nav: UINavigationController) -> UIViewController
    func routeToEditor(onSaved: @escaping (Recipe) -> Void)
    func routeToDetail(recipe: Recipe, onUpdated: @escaping (Recipe) -> Void)
}

enum RecipesListSort { case titleAsc, titleDesc, recent }
