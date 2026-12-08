//
//  ProductDetailView.swift
//  GymsharkCatalog
//
//  Created by omar sillah on 08/12/2026.
//

import SwiftUI

struct ProductDetailView: View {

    let product: Product
    @State private var showDescription = false

    private let sizeColumns = [
        GridItem(.adaptive(minimum: 60), spacing: 8)
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                imageGallery

                VStack(alignment: .leading, spacing: 20) {
                    productInformation

                    Divider()

                    sizeSection

                    Divider()

                    descriptionSection
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 24)
            }
        }
        .navigationTitle(product.title)
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showDescription) {
            ProductDescriptionSheet(html: product.description)
                .presentationDetents([.large])
        }
    }

    // MARK: - Image Gallery

    private var imageGallery: some View {
        let urls = product.imageURLs

        return Group {
            if urls.isEmpty {
                ProductImageView(url: nil)
            } else if urls.count == 1 {
                ProductImageView(url: urls.first)
            } else {
                TabView {
                    ForEach(urls, id: \.self) { url in
                        ProductImageView(url: url)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .always))
                .indexViewStyle(.page(backgroundDisplayMode: .always))
                .aspectRatio(3.0 / 4.0, contentMode: .fit)
            }
        }
    }

    // MARK: - Product Information

    private var productInformation: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(product.title)
                .font(.title2)
                .fontWeight(.bold)

            Text(product.colour)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Text(product.type)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Text(product.price.formatted(.currency(code: "GBP")))
                .font(.title3)
                .fontWeight(.semibold)

            if let labels = product.labels {
                ForEach(Array(labels.enumerated()), id: \.offset) { entry in
                    ProductLabelView(label: entry.element)
                }
            }
        }
    }

    // MARK: - Sizes

    private var sizeSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(product.inStock ? "In stock" : "Out of stock")
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundStyle(
                    product.inStock ? Color.green : Color.red
                )

            Text("Available sizes")
                .font(.headline)

            if product.availableSizes.isEmpty {
                Text("No size information available.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            } else {
                LazyVGrid(columns: sizeColumns, spacing: 8) {
                    ForEach(product.availableSizes) { size in
                        sizeView(size)
                    }
                }
            }
        }
    }

    private func sizeView(_ size: ProductSize) -> some View {
        let isAvailable = product.inStock && size.inStock

        return Text(size.size)
            .font(.subheadline)
            .fontWeight(.medium)
            .strikethrough(!isAvailable)
            .foregroundStyle(
                isAvailable ? Color.primary : Color.secondary
            )
            .frame(maxWidth: .infinity)
            .frame(minHeight: 44)
            .background(
                Color.primary.opacity(isAvailable ? 0.03 : 0.08)
            )
            .overlay {
                Rectangle()
                    .strokeBorder(Color.secondary.opacity(0.3))
            }
            .accessibilityLabel(
                "\(size.size), \(isAvailable ? "available" : "unavailable")"
            )
    }

    // MARK: - Description

    private var descriptionSection: some View {
        Button {
            showDescription = true
        } label: {
            HStack {
                Text("Description")
                    .font(.headline)

                Spacer()

                Image(systemName: "plus")
                    .font(.subheadline)
                    .fontWeight(.medium)
            }
            .foregroundStyle(.primary)
            .padding(.vertical, 8)
            .frame(maxWidth: .infinity)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityHint("Opens the product description")
    }
}

#if DEBUG

#Preview("Product detail") {
    NavigationStack {
        ProductDetailView(product: PreviewData.product)
    }
}

#Preview("Product detail - Dark mode") {
    NavigationStack {
        ProductDetailView(product: PreviewData.product)
    }
    .preferredColorScheme(.dark)
}

#endif
