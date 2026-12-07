//
//  ProductListViewModelTests.swift
//  GymsharkCatalog
//
//  Created by omar sillah on 07/12/2026.
//

import Foundation
import XCTest
@testable import GymsharkCatalog

final class ProductListViewModelTests: XCTestCase {

    @MainActor
    func test_loadProducts_whenSuccessful_updatesStateToLoaded() async {
        // Given
        let products = [TestFixtures.makeProduct()]

        let service = MockProductService(
            result: .success(products)
        )

        let viewModel = ProductListViewModel(service: service)

        XCTAssertEqual(viewModel.state, .idle)

        // When
        await viewModel.loadProducts()

        // Then
        XCTAssertEqual(viewModel.state, .loaded(products))
        XCTAssertEqual(service.fetchCallCount, 1)
    }

    @MainActor
    func test_loadProducts_whenResponseIsEmpty_updatesStateToLoaded() async {
        // Given
        let service = MockProductService(
            result: .success([])
        )

        let viewModel = ProductListViewModel(service: service)

        // When
        await viewModel.loadProducts()

        // Then
        XCTAssertEqual(viewModel.state, .loaded([]))
        XCTAssertEqual(service.fetchCallCount, 1)
    }

    @MainActor
    func test_loadProducts_whenServiceFails_updatesStateToFailed() async {
        // Given
        let service = MockProductService(
            result: .failure(HTTPError.serverError(500))
        )

        let viewModel = ProductListViewModel(service: service)

        // When
        await viewModel.loadProducts()

        // Then
        XCTAssertEqual(viewModel.state, .failed)
        XCTAssertEqual(service.fetchCallCount, 1)
    }

    @MainActor
    func test_loadProducts_whenRetrySucceeds_updatesStateToLoaded() async {
        // Given
        let products = [TestFixtures.makeProduct()]

        let service = MockProductService(
            result: .failure(HTTPError.serverError(500))
        )

        let viewModel = ProductListViewModel(service: service)

        await viewModel.loadProducts()

        XCTAssertEqual(viewModel.state, .failed)

        // When
        service.result = .success(products)

        await viewModel.loadProducts()

        // Then
        XCTAssertEqual(viewModel.state, .loaded(products))
        XCTAssertEqual(service.fetchCallCount, 2)
    }
}
