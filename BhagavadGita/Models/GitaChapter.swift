//
//  GitaChapter.swift
//  MyApp
//
//  Created by Vikas Vaish on 06/10/26.
//

import Foundation

nonisolated struct GitaChapter: Codable, Sendable, Identifiable {
    let id: Int?
    let name: String?
    let slug: String?
    let nameTransliterated: String?
    let nameTranslated: String?
    let versesCount: Int?
    let chapterNumber: Int?
    let nameMeaning: String?
    let chapterSummary: String?
    let chapterSummaryHindi: String?

    enum CodingKeys: String, CodingKey {
        case id = "id"
        case name = "name"
        case slug = "slug"
        case nameTransliterated = "name_transliterated"
        case nameTranslated = "name_translated"
        case versesCount = "verses_count"
        case chapterNumber = "chapter_number"
        case nameMeaning = "name_meaning"
        case chapterSummary = "chapter_summary"
        case chapterSummaryHindi = "chapter_summary_hindi"
    }
}
