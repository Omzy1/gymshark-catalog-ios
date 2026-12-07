//
//  Untitled.swift
//  GymsharkCatalog
//
//  Created by omar sillah on 07/12/2026.
//


import Foundation
import XCTest
@testable import GymsharkCatalog

final class ProductTests: XCTestCase {

    @MainActor
    func test_imageURL_whenFeaturedImageIsInvalid_returnsGalleryImage() {
        // Given
        let product = TestFixtures.makeProduct(
            featuredMedia: ProductMedia(
                src: "invalid-url",
                alt: nil
            ),
            media: [
                ProductMedia(
                    src: "another-invalid-url",
                    alt: nil
                ),
                ProductMedia(
                    src: "https://example.com/gallery.jpg",
                    alt: "Gallery image"
                )
            ]
        )

        // When
        let imageURL = product.imageURL

        // Then
        XCTAssertEqual(
            imageURL,
            URL(string: "https://example.com/gallery.jpg")
        )
    }

    @MainActor
    func test_imageURL_whenNoValidImagesExist_returnsNil() {
        // Given
        let product = TestFixtures.makeProduct(
            featuredMedia: nil,
            media: [
                ProductMedia(
                    src: "invalid-url",
                    alt: nil
                )
            ]
        )

        // When
        let imageURL = product.imageURL

        // Then
        XCTAssertNil(imageURL)
    }
}
