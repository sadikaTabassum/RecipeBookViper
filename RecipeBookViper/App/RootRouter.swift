//
//  RootRouter.swift
//  RecipeBookViper
//
//  Created by Sadika Tabassum on 6/10/25.
//
import SwiftUI
import UIKit

enum RootRouter {
    static func bootstrap() -> some View {
        let nav  = UINavigationController()
        let repo = RecipeRepositoryInMemory()

     
        let listVC = RecipesListRouter.buildList(repo: repo, nav: nav)


        nav.setViewControllers([listVC], animated: false)
        return UIKitWrapper(nav: nav)
    }

    private struct UIKitWrapper: UIViewControllerRepresentable {
        let nav: UINavigationController
        func makeUIViewController(context: Context) -> UINavigationController { nav }
        func updateUIViewController(_ uiViewController: UINavigationController, context: Context) {}
    }
}
