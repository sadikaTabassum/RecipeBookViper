

import SwiftUI
import Combine

final class RecipesListViewAdapter: ObservableObject, RecipesListViewProtocol {
    @Published var items: [Recipe] = []
    
    func displayRecipes(_ items: [Recipe]) {
        DispatchQueue.main.async {
            self.items = items
            print("Updated items: \(self.items)")
        }
    }
}


struct RecipesListView: View {
    let controller: RecipesListPresenterProtocol
    @ObservedObject private var adapter: RecipesListViewAdapter
    @State private var searchText = ""
    @State private var sort: RecipesListSort = .recent

    init(controller: RecipesListPresenterProtocol, adapter: RecipesListViewAdapter = RecipesListViewAdapter()) {
        self.controller = controller
        self._adapter = ObservedObject(wrappedValue: adapter)
    }

    var body: some View {
        List {
            ForEach(adapter.items) { r in
                VStack(alignment: .leading) {
                    Text(r.title)
                        .font(.headline)
                        .foregroundColor(.pink)
                    
                    Text("Ingredients: \(r.ingredients)")
                        .font(.subheadline)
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
        .tint(.pink)
        
        .onChange(of: searchText) { controller.applySearch(searchText) }
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                            Menu {
                                Button("Title (A–Z)") { sort = .titleAsc; controller.applySort(by: .titleAsc) }
                                Button("Title (Z–A)") { sort = .titleDesc; controller.applySort(by: .titleDesc) }
                                Button("Recent") { sort = .recent; controller.applySort(by: .recent) }
                            } label: {
                                Image(systemName: "arrow.up.arrow.down")
                                    .foregroundColor(.pink)
                            }
                          
                        }
            ToolbarItem(placement: .navigationBarTrailing) {
                Button { controller.didTapAdd() } label: {
                    Image(systemName: "plus")
                        .foregroundColor(.pink)
                }
            }
        }
        .navigationTitle("Recipes")
        .onAppear { controller.viewDidLoad() }
    }
}

 
extension UIHostingController where Content == RecipesListView {
    var viperView: RecipesListViewProtocol {
        (self.rootView as RecipesListView).protocolProxy
    }
}

private extension RecipesListView {
    var protocolProxy: RecipesListViewProtocol { adapter }
}
