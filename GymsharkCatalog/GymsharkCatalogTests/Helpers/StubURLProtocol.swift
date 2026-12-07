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
        case "/success":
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
            client?.urlProtocol(
                self,
                didFailWithError: URLError(.badServerResponse)
            )
            return
        }
        
        client?.urlProtocol(
            self,
            didReceive: response,
            cacheStoragePolicy: .notAllowed
        )
        
        client?.urlProtocol(self, didLoad: Data("Success".utf8))
        client?.urlProtocolDidFinishLoading(self)
    }
    
    override func stopLoading() {}
}
