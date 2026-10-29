//
//  EndPoints.swift
//  MyApp
//
//  Created by Vikas Vaish on 06/10/26.
//

import Foundation

enum EndPoints {
    case AllChapters
    case ChapterDetail(Int)
    case VerseDetail(Int, Int)
    
    private var baseUrl: URL {
        URL(string: "https://bhagavad-gita3.p.rapidapi.com/v2")!
    }
    
    private var path: String {
        switch self {
        case .AllChapters:
            return "/chapters/"
        case .ChapterDetail(let id):
            return "/chapters/\(id)/"
        case .VerseDetail(let chapter, let verse):
            return "chapters/\(chapter)/verses/\(verse)/"
        }
    }
    var url: URL {
        baseUrl.appending(path: path)
    }
}
