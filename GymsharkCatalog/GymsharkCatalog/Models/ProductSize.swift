//
//  ProductSize.swift
//  
//
//  Created by omar sillah on 07/12/2026.
//

struct ProductSize: Decodable, Identifiable, Equatable {
    let id: Int64
    let size: String
    let inStock: Bool
}
