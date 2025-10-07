//
//  RecipeEditorInteractor.swift
//  RecipeBookViper
//
//  Created by Sadika Tabassum on 6/10/25.
//

import Foundation

final class RecipeEditorInteractor: RecipeEditorInteractorProtocol {
    private let repo: RecipeRepository
    private let editing: Recipe?

    init(repo: RecipeRepository, editing: Recipe?) {
        self.repo = repo
        self.editing = editing
    }
    func initialRecipe() -> Recipe? { editing }
    func save(_ recipe: Recipe) {
        if editing == nil { repo.add(recipe) } else { repo.update(recipe) }
    }
}
