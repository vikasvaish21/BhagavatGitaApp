//
//  MockGitaRepository.swift
//  BhagavadGitaTests
//
//  Created by Vikas Vaish on 20/10/26.
//

import Foundation
@testable import BhagavadGita

final class MockGitaRepository: GitaRepositoryProtocol {
    var chapterResult: Result<[GitaChapter], Error> = .success([])
    var chapterDetailResult: Result<ChapterDetails, Error> = .failure(NSError(domain: "TestError", code: 1))
    var verseDetailResult: Result<VerseDetail, Error> = .failure(NSError(domain: "TestError", code: 1))
    var showDelay = false
    var onFetchedStarted:(() -> Void)?
    
    func fetchAllChapter() async throws -> [BhagavadGita.GitaChapter] {
        onFetchedStarted?()
        if showDelay {
            try await Task.sleep(for: .milliseconds(200))
        }
        return try chapterResult.get()
    }
    
    func fetchChapterDetail(chapterId: Int) async throws -> BhagavadGita.ChapterDetails {
        onFetchedStarted?()
        if showDelay {
            try await Task.sleep(for: .milliseconds(200))
            
        }
        return try chapterDetailResult.get()
    }
    
    func fetchVerseDetail(chapterId: Int, verseNumber: Int) async throws -> BhagavadGita.VerseDetail {
        onFetchedStarted?()
        if showDelay {
            try await Task.sleep(for: .milliseconds(200))
        }
        return try verseDetailResult.get()
    }
    
    
}
