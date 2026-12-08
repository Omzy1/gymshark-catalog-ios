//
//  ProductDescription.swift
//  GymsharkCatalog
//
//  Created by omar sillah on 08/12/2026.
//

import Foundation
import UIKit

struct ProductDescription {

    enum Section: String, CaseIterable {
        case overview = "Overview"
        case features = "Features"
        case sizeAndFit = "Size & Fit"
        case materialsAndCare = "Materials & Care"
        case additionalInformation = "Additional Information"
    }

    private(set) var sections: [Section: [String]] = [:]

    @MainActor
    init(html: String) {
        guard let attributedString = try? NSAttributedString(
            data: Data(html.utf8),
            options: [
                .documentType: NSAttributedString.DocumentType.html,
                .characterEncoding: String.Encoding.utf8.rawValue
            ],
            documentAttributes: nil
        ) else {
            self.init(text: "Description unavailable.")
            return
        }

        self.init(text: attributedString.string)
    }
    
    init(text: String) {
        let lines = text
            .components(separatedBy: .newlines)
            .map {
                $0.trimmingCharacters(
                    in: .whitespacesAndNewlines
                )
            }
            .filter { !$0.isEmpty }

        var hasSeenBullet = false

        for line in lines {
            let isBullet = line.hasPrefix("- ")
                || line.hasPrefix("-\t")
                || line.hasPrefix("•")
                || line.hasPrefix("– ")
                || line.hasPrefix("* ")

            let content = isBullet
                ? String(line.dropFirst())
                    .trimmingCharacters(in: .whitespaces)
                : line

            guard !content.isEmpty else { continue }

            if isBullet {
                hasSeenBullet = true
            }

            let section: Section

            if content.lowercased().hasPrefix("note:") {
                section = .additionalInformation
            } else if !hasSeenBullet {
                section = .overview
            } else {
                section = Self.section(for: content)
            }

            sections[section, default: []].append(content)
        }
    }

    func items(for section: Section) -> [String] {
        sections[section] ?? []
    }

    private static func section(for text: String) -> Section {
        let text = text.lowercased()

        if text.hasPrefix("sku:")
            || text.hasPrefix("note")
            || text.contains("swing tag") {
            return .additionalInformation
        }

        if text.range(
            of: #"\d+(?:[.,]\d+)?\s*%"#,
            options: .regularExpression
        ) != nil
            || text.contains("machine wash")
            || text.contains("hand wash")
            || text.contains("tumble dry")
            || text.contains("do not iron")
            || text.contains("do not bleach") {
            return .materialsAndCare
        }

        let fitKeywords = [
            "fit",
            "model",
            "wears",
            "sizing",
            "high-waisted",
            "high waisted",
            "mid-waisted",
            "high rise",
            "mid rise",
            "low rise",
            "full length",
            "full-length",
            "7/8 length",
            "inseam"
        ]

        if fitKeywords.contains(where: { text.contains($0) }) {
            return .sizeAndFit
        }

        return .features
    }
}
