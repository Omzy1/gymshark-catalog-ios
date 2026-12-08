//
//  ProductLabelView.swift
//  GymsharkCatalog
//
//  Created by omar sillah on 08/12/2026.
//

import SwiftUI

struct ProductLabelView: View {

    let label: String

    var body: some View {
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

#Preview {
    VStack(alignment: .leading, spacing: 8) {
        ProductLabelView(label: "new")
        ProductLabelView(label: "going-fast")
        ProductLabelView(label: "recycled-nylon")
    }
    .padding()
}

#endif
