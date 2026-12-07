//
//  ProductMedia.swift
//  
//
//  Created by omar sillah on 07/12/2026.
//

import Foundation

struct ProductMedia: Decodable, Equatable {
    let src: String?
    let alt: String?

    var url: URL? {
        guard let src,
              let url = URL(string: src),
              url.scheme?.lowercased() == "https",
              let host = url.host,
              !host.isEmpty else {
            return nil
        }

        return url
    }
}
