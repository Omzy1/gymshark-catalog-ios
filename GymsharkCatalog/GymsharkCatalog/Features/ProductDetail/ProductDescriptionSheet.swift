//
//  ProductDescriptionSheet.swift
//  GymsharkCatalog
//
//  Created by omar sillah on 08/12/2026.
//

import SwiftUI

struct ProductDescriptionSheet: View {

    let html: String

    @Environment(\.dismiss) private var dismiss

    @State private var description: ProductDescription?

    var body: some View {
        NavigationStack {
            ScrollView {
                if let description {
                    if description.sections.isEmpty {
                        Text("No description available.")
                            .foregroundStyle(.secondary)
                            .frame(maxWidth: .infinity)
                            .padding()
                    } else {
                        VStack(alignment: .leading, spacing: 24) {
                            ForEach(
                                ProductDescription.Section.allCases,
                                id: \.self
                            ) { section in
                                let items = description.items(for: section)
                                
                                if !items.isEmpty {
                                    sectionView(
                                        section,
                                        items: items
                                    )
                                }
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(20)
                    }
                } else {
                    ProgressView()
                        .frame(maxWidth: .infinity)
                        .padding(40)
                }
            }
            .navigationTitle("Description")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .font(.title2)
                            .foregroundStyle(.secondary)
                    }
                    .accessibilityLabel("Close description")
                }
            }
        }
        .presentationDragIndicator(.visible)
        .task(id: html) {
            description = ProductDescription(html: html)
        }
    }

    private func sectionView(_ section: ProductDescription.Section, items: [String]) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(section.rawValue)
                .font(.headline)
                .accessibilityAddTraits(.isHeader)

            ForEach(
                Array(items.enumerated()),
                id: \.offset
            ) { entry in
                if section == .overview {
                    Text(entry.element)
                        .font(.body)
                        .lineSpacing(4)
                        .fixedSize(
                            horizontal: false,
                            vertical: true
                        )
                } else {
                    bulletPoint(entry.element)
                }
            }

            Divider()
        }
    }

    private func bulletPoint(_ text: String) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 10) {
            Text("•")
                .fontWeight(.semibold)
                .accessibilityHidden(true)

            Text(text)
                .font(.subheadline)
                .lineSpacing(3)
                .fixedSize(
                    horizontal: false,
                    vertical: true
                )
        }
        .foregroundStyle(.primary)
    }
}

#if DEBUG

#Preview("Product description") {
    ProductDescriptionSheet(
        html: """
        <p><strong>BUILT FOR TRAINING</strong></p>
        <p>Designed for comfort throughout your workout.</p>
        <p>
        - High-waisted<br>
        - Compressive fit<br>
        - Sweat-wicking fabric<br>
        - Concealed waistband pocket<br>
        - 80% Nylon, 20% Elastane<br>
        - Model wears a size M<br>
        - SKU: ABC123
        </p>
        """
    )
}

#endif
