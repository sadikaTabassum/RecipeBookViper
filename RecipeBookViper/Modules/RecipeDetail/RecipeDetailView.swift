//
//  RecipeDetailView.swift
//  RecipeBookViper
//
//  Created by Sadika Tabassum on 6/10/25.
//

import SwiftUI
import Combine 

final class RecipeDetailAdapter: ObservableObject, RecipeDetailViewProtocol {
    @Published var recipe: Recipe?
    
    func show(_ recipe: Recipe) { DispatchQueue.main.async { self.recipe = recipe } }
    
    
}

struct RecipeDetailView: View {
    let controller: RecipeDetailPresenterProtocol
    @ObservedObject private var adapter: RecipeDetailAdapter

    init(controller: RecipeDetailPresenterProtocol, adapter: RecipeDetailAdapter) {
           self.controller = controller
           self._adapter = ObservedObject(wrappedValue: adapter) // Initialize @ObservedObject
       }
    
    var body: some View {
        Group {
            if let r = adapter.recipe {
                ScrollView {
                    if let data = r.photoData, let img = UIImage(data: data) {
                        Image(uiImage: img).resizable().scaledToFill().frame(height: 220).clipped()
                    }
                    VStack(alignment: .leading, spacing: 12) {
                        Text(r.title).font(.largeTitle).bold()
                        Button(r.isFavorite ? "★ Favorite" : "☆ Favorite") { controller.toggleFavorite() }
                        Text("Ingredients").font(.headline)
                        Text(r.ingredients)
                        Text("Instructions").font(.headline)
                        Text(r.instructions)
                    }.padding()
                }
                .toolbar {
                    ToolbarItemGroup(placement: .navigationBarTrailing) {
                        Button("Share") { controller.shareTapped() }
                        Button("Edit")  { controller.editTapped() }
                    }
                }
            } else {
                ProgressView().onAppear { controller.viewDidLoad() }
            }
        }
    }
}
extension UIHostingController where Content == RecipeDetailView {
    var viperView: RecipeDetailViewProtocol {
        (self.rootView as RecipeDetailView).protocolProxy
    }
}

private extension RecipeDetailView {
    var protocolProxy: RecipeDetailViewProtocol { adapter }
}
