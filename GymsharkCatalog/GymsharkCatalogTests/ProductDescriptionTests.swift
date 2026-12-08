//
//  ProductDescriptionTests.swift
//  GymsharkCatalog
//
//  Created by omar sillah on 08/12/2026.
//

import XCTest
@testable import GymsharkCatalog

final class ProductDescriptionTests: XCTestCase {

    @MainActor
    func test_description_organisesContentIntoSections() {
        // Given
        let text = """
        Designed for everyday training.

        - High-waisted
        - Compressive fit
        - Sweat-wicking fabric
        - 80% Nylon, 20% Elastane
        - Model wears a size M
        - SKU: ABC123
        """

        // When
        let description = ProductDescription(text: text)

        // Then
        XCTAssertEqual(
            description.items(for: .overview),
            ["Designed for everyday training."]
        )

        XCTAssertEqual(
            description.items(for: .features),
            ["Sweat-wicking fabric"]
        )

        XCTAssertEqual(
            description.items(for: .sizeAndFit),
            [
                "High-waisted",
                "Compressive fit",
                "Model wears a size M"
            ]
        )

        XCTAssertEqual(
            description.items(for: .materialsAndCare),
            ["80% Nylon, 20% Elastane"]
        )

        XCTAssertEqual(
            description.items(for: .additionalInformation),
            ["SKU: ABC123"]
        )
    }

    @MainActor
    func test_description_whenContentIsEmpty_returnsNoSections() {
        // Given
        let text = "   \n   "

        // When
        let description = ProductDescription(text: text)

        // Then
        XCTAssertTrue(description.sections.isEmpty)
    }
}
