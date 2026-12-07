//
//  HTTPClient.swift
//  GymsharkCatalog
//
//  Created by omar sillah on 07/12/2026.
//

import Foundation

struct HTTPClient {

    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func data(from url: URL) async throws -> Data {
        let (data, response) = try await session.data(from: url)

       try validateResponse(response)
        
        return data
    }
    
    private func validateResponse(_ response: URLResponse) throws {
        guard let response = response as? HTTPURLResponse else {
            throw HTTPError.invalidResponse
        }

        switch response.statusCode {
        case 200..<300:
            return
        case 400:
            throw HTTPError.badRequest
        case 404:
            throw HTTPError.notFound
        case 400..<500:
            throw HTTPError.clientError(response.statusCode)
        case 500..<600:
            throw HTTPError.serverError(response.statusCode)
        default:
            throw HTTPError.unexpectedStatusCode(response.statusCode)
        }
    }

}
