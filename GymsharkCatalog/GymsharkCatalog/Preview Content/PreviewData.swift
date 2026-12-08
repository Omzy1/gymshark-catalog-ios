//
//  PreviewData.swift
//  GymsharkCatalog
//
//  Created by omar sillah on 08/12/2026.
//

#if DEBUG

import Foundation

@MainActor
enum PreviewData {

    static let product = Product(
        id: 1,
        title: "Speed Leggings",
        price: 60,
        colour: "Navy",
        description: "<p>Designed for everyday training.</p>",
        type: "Leggings",
        featuredMedia: nil,
        media: nil,
        inStock: true,
        availableSizes: [
            ProductSize(id: 1, size: "S", inStock: true),
            ProductSize(id: 2, size: "M", inStock: true),
            ProductSize(id: 3, size: "L", inStock: false)
        ],
        labels: ["new", "popular"]
    )

    static let secondProduct = Product(
        id: 2,
        title: "Training Leggings",
        price: 45,
        colour: "Black",
        description: "<p>Comfortable and versatile.</p>",
        type: "Leggings",
        featuredMedia: nil,
        media: nil,
        inStock: true,
        availableSizes: [],
        labels: ["recycled-nylon"]
    )

    static let products = [
        product,
        secondProduct
    ]
}

@MainActor
struct PreviewProductService: ProductServicing {

    let products: [Product]

    func fetchProducts() async throws -> [Product] {
        products
    }
}

#endif
