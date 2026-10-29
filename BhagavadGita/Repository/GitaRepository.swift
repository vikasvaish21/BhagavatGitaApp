//
//  GitaRepository.swift
//  MyApp
//
//  Created by Vikas Vaish on 06/10/26.
//

import Foundation


protocol GitaRepositoryProtocol {
    func fetchAllChapter() async throws -> [GitaChapter]
    func fetchChapterDetail(chapterId: Int) async throws -> ChapterDetails
    func fetchVerseDetail(chapterId: Int, verseNumber: Int) async throws -> VerseDetail
}

class GitaRepository: GitaRepositoryProtocol {
  
    private let apiService: APIClientProtocol
    
    init(apiService: APIClientProtocol) {
        self.apiService = apiService
    }
    
    func fetchAllChapter() async throws -> [GitaChapter] {
        let response = try await apiService.request(endPoint: .AllChapters, expected: [GitaChapter].self)
        return response
    }
     
    
    func fetchChapterDetail(chapterId: Int) async throws -> ChapterDetails {
        let response = try await apiService.request(endPoint: .ChapterDetail(chapterId), expected: ChapterDetails.self)
        return response
    }
    
    func fetchVerseDetail(chapterId: Int, verseNumber: Int) async throws -> VerseDetail {
        let response = try await apiService.request(endPoint: .VerseDetail(chapterId, verseNumber), expected: VerseDetail.self)
        return response
    }
}
