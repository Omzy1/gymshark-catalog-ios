//
//  Untitled.swift
//  
//
//  Created by omar sillah on 07/12/2026.
//


import Foundation
import Combine

@MainActor
final class ProductListViewModel: ObservableObject {

    enum State: Equatable {
        case idle
        case loading
        case loaded([Product])
        case failed
    }

    @Published private(set) var state: State = .idle

    private let service: any ProductServicing

    init(service: any ProductServicing) {
        self.service = service
    }

    func loadProducts() async {
        guard state != .loading else { return }

        state = .loading

        do {
            let products = try await service.fetchProducts()
            try Task.checkCancellation()
            state = .loaded(products)
        } catch {
            state = Task.isCancelled ? .idle : .failed
        }
    }
}
