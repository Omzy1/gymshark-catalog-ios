//
//  TestFixtures.swift
//  GymsharkCatalog
//
//  Created by omar sillah on 07/12/2026.
//

import Foundation
@testable import GymsharkCatalog

enum TestFixtures {

    nonisolated static let productResponseJSON = """
    {
        "hits": [
            {
                "id": 1,
                "title": "Speed Leggings",
                "price": 60,
                "colour": "Navy",
                "description": "<p>Training leggings</p>",
                "type": "Leggings",
                "featuredMedia": {
                    "src": "https://example.com/featured.jpg",
                    "alt": "Speed Leggings"
                },
                "media": [
                    {
                        "src": "https://example.com/gallery.jpg",
                        "alt": "Side view"
                    }
                ],
                "inStock": true,
                "availableSizes": [
                    {
                        "id": 10,
                        "size": "M",
                        "inStock": true
                    }
                ],
                "labels": ["new", "popular"]
            },
            {
                "id": 2,
                "title": "Training Leggings",
                "price": 50,
                "colour": "Black",
                "description": "<p>Everyday training</p>",
                "type": "Leggings",
                "inStock": false,
                "availableSizes": []
            }
        ]
    }
    """

    static func makeProduct(featuredMedia: ProductMedia? = nil, media: [ProductMedia]? = nil) -> Product {
        Product(
            id: 1,
            title: "Speed Leggings",
            price: 60,
            colour: "Navy",
            description: "<p>Training leggings</p>",
            type: "Leggings",
            featuredMedia: featuredMedia,
            media: media,
            inStock: true,
            availableSizes: [],
            labels: ["new"]
        )
    }
}
