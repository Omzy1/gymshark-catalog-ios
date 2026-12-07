//
//  Untitled.swift
//  GymsharkCatalog
//
//  Created by omar sillah on 07/12/2026.
//

import Foundation
import XCTest
@testable import GymsharkCatalog

final class ProductDecodingTests: XCTestCase {

    @MainActor
    func test_decode_whenResponseIsValid_returnsProducts() throws {
        // Given
        let data = Data(TestFixtures.productResponseJSON.utf8)

        // When
        let response = try JSONDecoder()
            .decode(ProductResponse.self, from: data)

        // Then
        XCTAssertEqual(response.hits.count, 2)

        let product = try XCTUnwrap(response.hits.first)

        XCTAssertEqual(product.id, 1)
        XCTAssertEqual(product.title, "Speed Leggings")
        XCTAssertEqual(product.price, Decimal(60))
        XCTAssertEqual(product.colour, "Navy")
        XCTAssertEqual(product.type, "Leggings")
        XCTAssertTrue(product.inStock)
        XCTAssertEqual(product.labels, ["new", "popular"])
        XCTAssertEqual(product.availableSizes.first?.size, "M")
        XCTAssertEqual(product.availableSizes.first?.inStock, true)
        XCTAssertEqual(
            product.featuredMedia?.src,
            "https://example.com/featured.jpg"
        )
    }

    @MainActor
    func test_decode_whenOptionalPropertiesAreMissing_succeeds() throws {
        // Given
        let data = Data(TestFixtures.productResponseJSON.utf8)

        // When
        let response = try JSONDecoder()
            .decode(ProductResponse.self, from: data)

        let product = try XCTUnwrap(response.hits.last)

        // Then
        XCTAssertEqual(product.id, 2)
        XCTAssertNil(product.featuredMedia)
        XCTAssertNil(product.media)
        XCTAssertNil(product.labels)
        XCTAssertFalse(product.inStock)
    }
}

