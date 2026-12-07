//
//  ProductService.swift
//  
//
//  Created by omar sillah on 07/12/2026.
//

import Foundation

@MainActor
protocol ProductServicing {
    func fetchProducts() async throws -> [Product]
}

enum ProductServiceError: Error {
    case invalidResponse
    case invalidStatusCode(Int)
}

struct ProductService: ProductServicing {

    private let session: URLSession
    private let endpoint: URL

    init(
        session: URLSession = .shared,
        endpoint: URL = URL(
            string: "https://cdn.develop.gymshark.com/training/mock-product-responses/algolia-example-payload.json"
        )!
    ) {
        self.session = session
        self.endpoint = endpoint
    }

    func fetchProducts() async throws -> [Product] {
        let (data, response) = try await session.data(from: endpoint)

        guard let response = response as? HTTPURLResponse else {
            throw ProductServiceError.invalidResponse
        }

        guard (200..<300).contains(response.statusCode) else {
            throw ProductServiceError.invalidStatusCode(
                response.statusCode
            )
        }

        return try JSONDecoder()
            .decode(ProductResponse.self, from: data)
            .hits
    }
}
