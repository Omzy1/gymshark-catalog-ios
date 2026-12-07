//
//  MockProductService.swift
//  GymsharkCatalog
//
//  Created by omar sillah on 07/12/2026.
//

import Foundation
@testable import GymsharkCatalog

@MainActor
final class MockProductService: ProductServicing {

    var result: Result<[Product], Error>

    private(set) var fetchCallCount = 0

    init(result: Result<[Product], Error>) {
        self.result = result
    }

    func fetchProducts() async throws -> [Product] {
        fetchCallCount += 1
        return try result.get()
    }
}
