//
//  StubURLProtocol.swift
//  GymsharkCatalog
//
//  Created by omar sillah on 07/12/2026.
//

import Foundation

final class StubURLProtocol: URLProtocol {
    
    override class func canInit(with request: URLRequest) -> Bool {
        true
    }
    
    override class func canonicalRequest(for request: URLRequest) -> URLRequest {
        request
    }
    
    static func makeSession() -> URLSession {
        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [StubURLProtocol.self]

        return URLSession(configuration: configuration)
    }
    
    override func startLoading() {
        guard let url = request.url else {
            client?.urlProtocol(
                self,
                didFailWithError: URLError(.badURL)
            )
            return
        }
        
        let statusCode: Int

        switch url.path {
        case "/success", "/products", "/invalid-json":
            statusCode = 200
        case "/bad-request":
            statusCode = 400
        case "/not-found":
            statusCode = 404
        case "/unexpected":
            statusCode = 418
        case "/failure":
            statusCode = 500
        case "/unavailable":
            statusCode = 503
        default:
            statusCode = 500
        }
        
        guard let response = HTTPURLResponse(
            url: url,
            statusCode: statusCode,
            httpVersion: nil,
            headerFields: nil
        ) else {
            client?.urlProtocol(self, didFailWithError: URLError(.badServerResponse))
            return
        }
        
        client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
        
        let data: Data

        switch url.path {
        case "/products":
            data = Data(TestFixtures.productResponseJSON.utf8)
        case "/invalid-json":
            data = Data("Invalid JSON".utf8)
        default:
            data = Data("Success".utf8)
        }

        client?.urlProtocol(self, didLoad: data)
        client?.urlProtocolDidFinishLoading(self)
    }
    
    override func stopLoading() {}
}
