//
//  Untitled.swift
//  
//
//  Created by omar sillah on 07/12/2026.
//

import SwiftUI

struct ProductListView: View {

    @StateObject private var viewModel: ProductListViewModel

    private let columns = [
        GridItem(.flexible(), spacing: 12, alignment: .top),
        GridItem(.flexible(), spacing: 12, alignment: .top)
    ]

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
                        emptyView
                    } else {
                        productGrid(products)
                    }

                case .failed:
                    errorView
                }
            }
            .navigationTitle("Catalogue")
        }
        .task {
            if case .idle = viewModel.state {
                await viewModel.loadProducts()
            }
        }
    }

    private func productGrid(_ products: [Product]) -> some View {
        ScrollView {
            LazyVGrid(
                columns: columns,
                alignment: .leading,
                spacing: 24
            ) {
                ForEach(products) { product in
                    NavigationLink {
                        ProductDetailView(product: product)
                    } label: {
                        ProductCardView(product: product)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
        }
    }

    private var emptyView: some View {
        VStack(spacing: 12) {
            Image(systemName: "shippingbox")
                .font(.largeTitle)

            Text("No products available")
                .font(.headline)

            Text("Please check back later.")
                .font(.subheadline)
        }
        .foregroundStyle(.secondary)
        .multilineTextAlignment(.center)
        .padding()
    }

    private var errorView: some View {
        VStack(spacing: 16) {
            Image(systemName: "exclamationmark.circle")
                .font(.largeTitle)
                .foregroundStyle(.secondary)

            Text("Unable to load products")
                .font(.headline)

            Text("Please check your connection and try again.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)

            Button("Try again") {
                Task {
                    await viewModel.loadProducts()
                }
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}


#if DEBUG

#Preview("Product catalogue") {
    ProductListView(
        viewModel: ProductListViewModel(
            service: PreviewProductService(
                products: PreviewData.products
            )
        )
    )
}

#Preview("Empty catalogue") {
    ProductListView(
        viewModel: ProductListViewModel(
            service: PreviewProductService(
                products: []
            )
        )
    )
}

#Preview("Catalogue - Dark mode") {
    ProductListView(
        viewModel: ProductListViewModel(
            service: PreviewProductService(
                products: PreviewData.products
            )
        )
    )
    .preferredColorScheme(.dark)
}

#endif
