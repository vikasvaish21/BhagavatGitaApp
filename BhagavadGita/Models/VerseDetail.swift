//
//  VerseDetail.swift
//  BhagavadGita
//
//  Created by Vikas Vaish on 19/10/26.
//

import Foundation

// MARK: - VerseDetail
nonisolated
struct VerseDetail: Codable, Sendable, Identifiable {
    let id: Int?
    let verseNumber: Int?
    let chapterNumber: Int?
    let slug: String?
    let text: String?
    let transliteration: String?
    let wordMeanings: String?
    let translations: [Commentary]
    let commentaries: [Commentary]

    enum CodingKeys: String, CodingKey {
        case id = "id"
        case verseNumber = "verse_number"
        case chapterNumber = "chapter_number"
        case slug = "slug"
        case text = "text"
        case transliteration = "transliteration"
        case wordMeanings = "word_meanings"
        case translations = "translations"
        case commentaries = "commentaries"
    }
}

// MARK: - Commentary
struct Commentary: Codable, Sendable, Identifiable {
    let id: Int?
    let description: String?
    let authorName: String?
    let language: Language?

    enum CodingKeys: String, CodingKey {
        case id = "id"
        case description = "description"
        case authorName = "author_name"
        case language = "language"
    }
}

enum Language: String, Codable {
    case english = "english"
    case hindi = "hindi"
    case sanskrit = "sanskrit"
}
