//
//  Recipe.swift
//  RecipeBookViper
//
//  Created by Sadika Tabassum on 6/10/25.
//

import Foundation

public struct Recipe: Identifiable, Codable, Equatable {
    public let id: UUID
    public var title: String
    public var ingredients: String
    public var instructions: String
    public var isFavorite: Bool
    public var photoData: Data?

    public init(id: UUID = UUID(),
                title: String,
                ingredients: String,
                instructions: String,
                isFavorite: Bool = false,
                photoData: Data? = nil) {
        self.id = id
        self.title = title
        self.ingredients = ingredients
        self.instructions = instructions
        self.isFavorite = isFavorite
        self.photoData = photoData
    }
}
