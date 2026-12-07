//
//  HTTPClientTests.swift
//  GymsharkCatalog
//
//  Created by omar sillah on 07/12/2026.
//

import Foundation
import XCTest
@testable import GymsharkCatalog

final class HTTPClientTests: XCTestCase {

    @MainActor
    func test_data_whenResponseIsSuccessful_returnsData() async throws {
        // Given
        let session = makeSession()
        defer { session.invalidateAndCancel() }

        let client = HTTPClient(session: session)
        let url = try XCTUnwrap(
            URL(string: "https://example.com/success")
        )

        // When
        let data = try await client.data(from: url)

        // Then
        XCTAssertEqual(data, Data("Success".utf8))
    }

    @MainActor
    func test_data_whenStatusCodeIsInvalid_throwsExpectedError() async throws {
        // Given
        let session = makeSession()
        defer { session.invalidateAndCancel() }

        let client = HTTPClient(session: session)

        let scenarios: [(path: String, expectedError: HTTPError)] = [
            ("/bad-request", .badRequest),
            ("/not-found", .notFound),
            ("/unexpected", .clientError(418)),
            ("/failure", .serverError(500)),
            ("/unavailable", .serverError(503))
        ]

        // When / Then
        for scenario in scenarios {
            let url = try XCTUnwrap(
                URL(string: "https://example.com\(scenario.path)")
            )

            do {
                _ = try await client.data(from: url)
                XCTFail("Expected an error for \(scenario.path)")
            } catch {
                XCTAssertEqual(
                    error as? HTTPError,
                    scenario.expectedError,
                    "Unexpected error for \(scenario.path)"
                )
            }
        }
    }

    private func makeSession() -> URLSession {
        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [StubURLProtocol.self]

        return URLSession(configuration: configuration)
    }
}
