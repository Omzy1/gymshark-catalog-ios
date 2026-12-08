//
//  ProductCardView.swift
//  GymsharkCatalog
//
//  Created by omar sillah on 08/12/2026.
//

import SwiftUI

struct ProductCardView: View {

    let product: Product

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            ProductImageView(url: product.imageURL)
                .accessibilityHidden(true)

            Text(product.title)
                .font(.subheadline)
                .fontWeight(.semibold)
                .lineLimit(2)

            Text(product.colour)
                .font(.caption)
                .foregroundStyle(.secondary)

            Text(product.price.formatted(.currency(code: "GBP")))
                .font(.subheadline)
                .fontWeight(.semibold)

            if let labels = product.labels {
                ForEach(Array(labels.enumerated()), id: \.offset) { entry in
                    labelView(entry.element)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
    }

    private func labelView(_ label: String) -> some View {
        Text(
            label
                .replacingOccurrences(of: "-", with: " ")
                .uppercased()
        )
        .font(.caption2)
        .fontWeight(.semibold)
        .padding(.horizontal, 8)
        .padding(.vertical, 5)
        .background(Color.primary.opacity(0.08))
    }
}

#if DEBUG

#Preview("Product card") {
    ProductCardView(product: PreviewData.product)
        .frame(width: 180)
        .padding()
}

#Preview("Product card - Dark mode") {
    ProductCardView(product: PreviewData.product)
        .frame(width: 180)
        .padding()
        .preferredColorScheme(.dark)
}

#endif
