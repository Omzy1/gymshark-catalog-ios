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
    
    init() {
           configureCache()
       }
    
    var body: some Scene {
        WindowGroup {
            ProductListView(
                viewModel: ProductListViewModel(
                    service: ProductService()
                )
            )
        }
    }
    private func configureCache() {
            URLCache.shared.memoryCapacity = 20 * 1024 * 1024 // 20MB Memory Cache
            URLCache.shared.diskCapacity = 100 * 1024 * 1024 // 100 MB Disk Cache
        }
}
