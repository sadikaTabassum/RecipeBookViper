//
//  RecipesListView.swift
//  RecipeBookViper
//
//  Created by Sadika Tabassum on 6/10/25.
//

import SwiftUI
import Combine

// A small adapter so SwiftUI view conforms to the ViewProtocol.
final class RecipesListViewAdapter: ObservableObject, RecipesListViewProtocol {
    @Published var items: [Recipe] = []
    
    func displayRecipes(_ items: [Recipe]) {
        DispatchQueue.main.async {
            self.items = items
            print("Updated items: \(self.items)")  // Debugging line
        }
    }
}

struct RecipesListView: View {
    // Presenter controller is held outside via closure calls
    let controller: RecipesListPresenterProtocol
    @ObservedObject private var adapter: RecipesListViewAdapter // Changed to @ObservedObject
    @State private var searchText = ""
    @State private var sort: RecipesListSort = .recent

    init(controller: RecipesListPresenterProtocol, adapter: RecipesListViewAdapter = RecipesListViewAdapter()) {
        self.controller = controller
        self._adapter = ObservedObject(wrappedValue: adapter) // Initialize adapter through the init
    }

    var body: some View {
        List {
            ForEach(adapter.items) { r in
                VStack(alignment: .leading) {
                    Text(r.title).font(.headline)
                    Text("Ingredients: \(r.ingredients)").font(.subheadline)
                }
                .contentShape(Rectangle())
                .onTapGesture { controller.didSelectRecipe(id: r.id) }
            }
            .onDelete { offsets in
                let ids = offsets.map { adapter.items[$0].id }
                adapter.items.remove(atOffsets: offsets)
                ids.forEach { controller.didDeleteRecipe(id: $0) }
            }
        }
        .searchable(text: $searchText, placement: .navigationBarDrawer)
        .onChange(of: searchText) { controller.applySearch(searchText) } 
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Menu {
                    Button("Title (A–Z)") { sort = .titleAsc; controller.applySort(by: .titleAsc) }
                    Button("Title (Z–A)") { sort = .titleDesc; controller.applySort(by: .titleDesc) }
                    Button("Recent")      { sort = .recent; controller.applySort(by: .recent) }
                } label: { Label("Sort", systemImage: "arrow.up.arrow.down") }
            }
            ToolbarItem(placement: .navigationBarTrailing) {
                Button { controller.didTapAdd() } label: { Image(systemName: "plus") }
            }
        }
        .navigationTitle("Recipes")
        .onAppear { controller.viewDidLoad() }
    }
}

// Bridge so presenter can call displayRecipes on the SwiftUI view:
extension UIHostingController where Content == RecipesListView {
    var viperView: RecipesListViewProtocol {   // ← renamed (was rootView)
        (self.rootView as RecipesListView).protocolProxy
    }
}

private extension RecipesListView {
    var protocolProxy: RecipesListViewProtocol { adapter }
}
