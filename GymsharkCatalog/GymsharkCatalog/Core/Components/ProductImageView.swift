//
//  Untitled.swift
//  GymsharkCatalog
//
//  Created by omar sillah on 08/12/2026.
//

import SwiftUI
import UIKit

@MainActor
struct ProductImageView: View {

    let url: URL?

    @State private var phase: Phase = .loading

    private enum Phase {
        case loading
        case success(UIImage)
        case failure
    }

    private static let cache: NSCache<NSURL, UIImage> = {
        let cache = NSCache<NSURL, UIImage>()
        cache.totalCostLimit = 40 * 1024 * 1024 // 40MB
        return cache
    }()

    var body: some View {
        Color.gray.opacity(0.08)
            .aspectRatio(3.0 / 4.0, contentMode: .fit)
            .overlay {
                switch phase {
                case .loading:
                    ProgressView()

                case .success(let image):
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFill()

                case .failure:
                    placeholder
                }
            }
            .clipped()
            .task(id: url) {
                await loadImage()
            }
    }

    private var placeholder: some View {
        VStack(spacing: 8) {
            Image(systemName: "photo")
                .font(.system(size: 28))

            Text("Image unavailable")
                .font(.caption)
        }
        .foregroundStyle(.secondary)
    }

    private func loadImage() async {
        guard !Task.isCancelled else { return }

        guard let url else {
            phase = .failure
            return
        }

        let key = url as NSURL

        if let cachedImage = Self.cache.object(forKey: key) {
            phase = .success(cachedImage)
            return
        }

        phase = .loading

        do {
            let data = try await HTTPClient().data(from: url)

            try Task.checkCancellation()

            guard let image = UIImage(data: data) else {
                phase = .failure
                return
            }

            let cost = image.cgImage.map {
                $0.bytesPerRow * $0.height
            } ?? data.count

            Self.cache.setObject(
                image,
                forKey: key,
                cost: cost
            )

            phase = .success(image)
        } catch {
            guard !Task.isCancelled else { return }
            phase = .failure
        }
    }
}

#if DEBUG

#Preview("Missing image") {
    ProductImageView(url: nil)
        .frame(width: 180)
        .padding()
}

#Preview("Dark mode") {
    ProductImageView(url: nil)
        .frame(width: 180)
        .padding()
        .preferredColorScheme(.dark)
}

#endif
