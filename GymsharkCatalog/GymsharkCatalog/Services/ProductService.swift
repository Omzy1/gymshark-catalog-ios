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

struct ProductService: ProductServicing {

    private let httpClient: HTTPClient
    private let endpoint: URL

    init(
        httpClient: HTTPClient = HTTPClient(),
        endpoint: URL = URL(
            string: "https://cdn.develop.gymshark.com/training/mock-product-responses/algolia-example-payload.json"
        )!
    ) {
        self.httpClient = httpClient
        self.endpoint = endpoint
    }

    func fetchProducts() async throws -> [Product] {
        let data = try await httpClient.data(from: endpoint)

        return try JSONDecoder()
            .decode(ProductResponse.self, from: data)
            .hits
    }
}
