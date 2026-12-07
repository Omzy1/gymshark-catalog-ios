//
//  Untitled.swift
//  
//
//  Created by omar sillah on 07/12/2026.
//


import SwiftUI

struct ProductListView: View {

    @StateObject private var viewModel: ProductListViewModel

    init(viewModel: ProductListViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        NavigationStack {
            Group {
                switch viewModel.state {
                case .idle, .loading:
                    ProgressView("Loading products...")

                case .loaded(let products):
                    if products.isEmpty {
                        Text("No products available")
                            .foregroundStyle(.secondary)
                    } else {
                        List(products) { product in
                            VStack(alignment: .leading, spacing: 4) {
                                Text(product.title)
                                    .font(.headline)

                                Text(product.colour)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }

                case .failed:
                    VStack(spacing: 16) {
                        Text("Unable to load products")
                            .font(.headline)

                        Button("Try again") {
                            Task {
                                await viewModel.loadProducts()
                            }
                        }
                        .buttonStyle(.borderedProminent)
                    }
                }
            }
            .navigationTitle("Products")
        }
        .task {
            if case .idle = viewModel.state {
                await viewModel.loadProducts()
            }
        }
    }
}
