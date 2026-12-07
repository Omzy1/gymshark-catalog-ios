//
//  HTTPError.swift
//  GymsharkCatalog
//
//  Created by omar sillah on 07/12/2026.
//

enum HTTPError: Error, Equatable {
    case invalidResponse
    case badRequest //400
    case notFound //404
    case clientError(Int) //400..<500
    case serverError(Int) //550+
    case unexpectedStatusCode(Int)
}
