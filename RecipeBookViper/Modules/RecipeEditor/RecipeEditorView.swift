//
//  RecipeEditorView.swift
//  RecipeBookViper
//
//  Created by Sadika Tabassum on 6/10/25.
//

import SwiftUI
import Combine

final class RecipeEditorAdapter: ObservableObject, RecipeEditorViewProtocol {
    @Published var title = ""
    @Published var ingredients = ""
    @Published var instructions = ""
    func fill(with recipe: Recipe?) {
        DispatchQueue.main.async {
            self.title = recipe?.title ?? ""
            self.ingredients = recipe?.ingredients ?? ""
            self.instructions = recipe?.instructions ?? ""
        }
    }
    func dismiss() { /* no-op; router closes */ }
}

struct RecipeEditorView: View {
    let controller: RecipeEditorPresenterProtocol
    @StateObject private var adapter = RecipeEditorAdapter()

    var body: some View {
        Form {
            Section("Basics") {
                TextField("Title", text: $adapter.title)
            }
            Section("Ingredients") { TextEditor(text: $adapter.ingredients).frame(minHeight: 120) }
            Section("Instructions") { TextEditor(text: $adapter.instructions).frame(minHeight: 160) }
            Section { Button("Save") { controller.save(title: adapter.title, category: nil,
                                                       ingredients: adapter.ingredients,
                                                       instructions: adapter.instructions,
                                                       photoData: nil) } }
        }
        .navigationTitle("Recipe")
        .onAppear { controller.viewDidLoad() }
        .toolbar { ToolbarItem(placement: .cancellationAction) { Button("Cancel") { controller.cancel() } } }
    }
}
extension UIHostingController where Content == RecipeEditorView {
    var viperView: RecipeEditorViewProtocol {
        (self.rootView as RecipeEditorView).protocolProxy
    }
}

private extension RecipeEditorView {
    var protocolProxy: RecipeEditorViewProtocol { adapter }
}
