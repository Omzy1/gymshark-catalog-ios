// xcode: set sdk=iOS

//
//  GymsharkCatalogApp.swift
//  GymsharkCatalog
//
//  Created by omar sillah on 07/12/2026.
//

import SwiftUI

@main
struct GymsharkCatalogApp: App {
    var body: some Scene {
        WindowGroup {
            ProductListView(
                viewModel: ProductListViewModel(
                    service: ProductService()
                )
            )
        }
    }
}
