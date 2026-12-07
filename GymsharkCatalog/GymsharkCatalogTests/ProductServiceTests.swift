//
//  ProductServiceTests.swift
//  GymsharkCatalog
//
//  Created by omar sillah on 07/12/2026.
//


import Foundation
import XCTest
@testable import GymsharkCatalog

final class ProductServiceTests: XCTestCase {

    @MainActor
    func test_fetchProducts_whenResponseIsValid_returnsProducts() async throws {
        // Given
        let session = makeSession()
        defer { session.invalidateAndCancel() }

        let endpoint = try XCTUnwrap(
            URL(string: "https://example.com/products")
        )

        let service = ProductService(
            httpClient: HTTPClient(session: session),
            endpoint: endpoint
        )

        // When
        let products = try await service.fetchProducts()

        // Then
        XCTAssertEqual(products.count, 2)
        XCTAssertEqual(products.first?.id, 1)
        XCTAssertEqual(products.first?.title, "Speed Leggings")
    }

    @MainActor
    func test_fetchProducts_whenJSONIsInvalid_throwsDecodingError() async throws {
        // Given
        let session = makeSession()
        defer { session.invalidateAndCancel() }

        let endpoint = try XCTUnwrap(
            URL(string: "https://example.com/invalid-json")
        )

        let service = ProductService(
            httpClient: HTTPClient(session: session),
            endpoint: endpoint
        )

        // When / Then
        do {
            _ = try await service.fetchProducts()
            XCTFail("Expected a decoding error")
        } catch {
            XCTAssertTrue(
                error is DecodingError,
                "Unexpected error: \(error)"
            )
        }
    }

    private func makeSession() -> URLSession {
        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [StubURLProtocol.self]

        return URLSession(configuration: configuration)
    }
}
