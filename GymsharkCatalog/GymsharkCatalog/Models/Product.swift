//
//  Product.swift.swift
//  
//
//  Created by omar sillah on 07/12/2026.
//

import Foundation

struct Product: Decodable, Identifiable, Equatable {
    let id: Int64
    let title: String
    let price: Decimal
    let colour: String
    let description: String
    let type: String
    let featuredMedia: ProductMedia?
    let media: [ProductMedia]?
    let inStock: Bool
    let availableSizes: [ProductSize]
    let labels: [String]?

    var imageURLs: [URL] {
        let featured = [featuredMedia?.url].compactMap { $0 }
        let gallery = media?.compactMap(\.url) ?? []

        var seen = Set<URL>()

        return (featured + gallery).filter {
            seen.insert($0).inserted
        }
    }
    
    var imageURL: URL? {
        imageURLs.first
    }
}
