//
//  RecipeDetailContracts.swift
//  RecipeBookViper
//
//  Created by Sadika Tabassum on 6/10/25.
//

import Foundation

protocol RecipeDetailViewProtocol: AnyObject {
    func show(_ recipe: Recipe)
}

protocol RecipeDetailPresenterProtocol: AnyObject {
    func viewDidLoad()
    func toggleFavorite()
    func shareTapped()
    func editTapped()
}

protocol RecipeDetailInteractorProtocol: AnyObject {
    func load()
    func toggleFavorite()
    var recipe: Recipe { get }
    func updateRecipe(_ updatedRecipe: Recipe)
    func update(updatedRecipe: Recipe)

}

protocol RecipeDetailRouterProtocol: AnyObject {
    func presentEditor(for recipe: Recipe, onSaved: @escaping (Recipe) -> Void)
    func presentShare(sheet: Any)
}
