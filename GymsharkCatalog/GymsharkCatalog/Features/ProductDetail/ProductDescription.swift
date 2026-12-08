//
//  ProductDescription.swift
//  GymsharkCatalog
//
//  Created by omar sillah on 08/12/2026.
//


import UIKit

struct ProductDescription {

    enum Section: String, CaseIterable {
        case overview = "Overview"
        case features = "Features"
        case sizeAndFit = "Size & Fit"
        case materialsAndCare = "Materials & Care"
        case additionalInformation = "Additional Information"
    }

    let sections: [Section: [String]]

    @MainActor
    init(html: String) {
        let attributedString = try? NSAttributedString(
            data: Data(html.utf8),
            options: [
                .documentType: NSAttributedString.DocumentType.html,
                .characterEncoding: String.Encoding.utf8.rawValue
            ],
            documentAttributes: nil
        )

        self.init(
            text: attributedString?.string ?? "Description unavailable."
        )
    }

    init(text: String) {
        var grouped: [Section: [String]] = [:]
        var currentSection: Section = .overview

        for line in text.components(separatedBy: .newlines) {
            let line = line.trimmingCharacters(in: .whitespaces)

            guard !line.isEmpty else { continue }

            let marker = ["- ", "-\t", "•", "– ", "* "]
                .first { line.hasPrefix($0) }

            let content = String(line.dropFirst(marker?.count ?? 0))
                .trimmingCharacters(in: .whitespaces)

            guard !content.isEmpty else { continue }

            let fallback: Section = marker == nil
                ? currentSection
                : .features

            currentSection = Self.section(
                for: content,
                fallback: fallback
            )

            grouped[currentSection, default: []].append(content)
        }

        sections = grouped
    }

    func items(for section: Section) -> [String] {
        sections[section] ?? []
    }

    private static func section(for content: String, fallback: Section) -> Section {
        let text = content.lowercased()

        func containsAny(_ keywords: [String]) -> Bool {
            keywords.contains { text.contains($0) }
        }

        if text.hasPrefix("sku:")
            || text.hasPrefix("note:")
            || text.contains("swing tag") {
            return .additionalInformation
        }

        let materials = [
            "nylon", "polyester", "elastane",
            "cotton", "spandex", "polyamide", "viscose"
        ]

        let care = [
            "machine wash", "hand wash",
            "tumble dry", "do not iron", "do not bleach"
        ]

        if (text.contains("%") && containsAny(materials))
            || containsAny(care) {
            return .materialsAndCare
        }

        if text.hasPrefix("model ")
            || text.hasPrefix("video model ") {
            return .sizeAndFit
        }

        if fallback != .overview && containsAny([
            " fit", "waisted", "rise",
            "length", "inseam", "sizing", "wears a size"
        ]) {
            return .sizeAndFit
        }

        return fallback
    }
}
