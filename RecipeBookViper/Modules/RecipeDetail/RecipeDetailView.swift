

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
           self._adapter = ObservedObject(wrappedValue: adapter)
       }
    
    
    
    var body: some View {
        Group {
            if let r = adapter.recipe {
                GeometryReader { proxy in
                    ScrollView {
                        if let data = r.photoData, let img = UIImage(data: data) {
                            Image(uiImage: img)
                                .resizable()
                                .scaledToFill()
                                .frame(height: 220)
                                .clipped()
                        }
                        
                        VStack(alignment: .center, spacing: 0) {
                            Text(r.title)
                                .font(.largeTitle)
                                .bold()
                                .foregroundColor(.pink)
                                .padding(.top, 40)
                                .padding(.bottom, 20)
                            
                            VStack(alignment: .leading, spacing: 20) {
                                VStack(alignment: .leading, spacing: 5) {
                                    Text("Ingredients")
                                        .font(.title2)
                                        .bold()
                                        .foregroundColor(.pink)
                                    
                                    Text(r.ingredients)
                                        .foregroundColor(.black)
                                }
                                
                                Rectangle()
                                    .fill(Color(red: 0.95, green: 0.8, blue: 0.8))
                                    .frame(height: 1)
                                
                                VStack(alignment: .leading, spacing: 5) {
                                    Text("Instructions")
                                        .font(.title2)
                                        .bold()
                                        .foregroundColor(.pink)
                                    
                                    Text(r.instructions)
                                        .foregroundColor(.black)
                                }
                                
                                Button(action: {
                                    controller.toggleFavorite()
                                }) {
                                    Text(r.isFavorite ? "★ Favorite" : "☆ Favorite")
                                        .foregroundColor(.pink)
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 8)
                                        .background(Color.white)
                                        .cornerRadius(5)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 5)
                                                .stroke(Color.pink, lineWidth: 1)
                                        )
                                }
                                .padding(.top, 10)
                            }
                            .frame(width: proxy.size.width * 0.80)
                            .padding(.horizontal, 20)
                            .padding(.vertical, 30)
                            .background(
                                RoundedRectangle(cornerRadius: 15)
                                    .stroke(Color.pink, lineWidth: 2)
                                    .background(Color.accentColor.opacity(0.01))
                            )
                            .padding(.horizontal)
                            
                            Spacer()
                        }
                    }
                }
                .toolbar {
                    ToolbarItemGroup(placement: .navigationBarTrailing) {
                        // Edit Button in Pink
                        Button("Edit") { controller.editTapped() }
                            .foregroundColor(.pink)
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

