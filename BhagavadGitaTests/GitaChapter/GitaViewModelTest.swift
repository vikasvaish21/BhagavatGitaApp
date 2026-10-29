//
//  GitaViewModelTest.swift
//  BhagavadGita
//
//  Created by Vikas Vaish on 23/10/26.
//

import Testing
@testable import BhagavadGita

import Foundation
@MainActor
class GitaViewModelTest {
    @Test func getAllChapter_WhenMultipleChaptersReturned_loadsAllChapters() async throws {
        let firstChapter = GitaChapter(
                id: 1,
                name: "Chapter One",
                slug: "chapter-one",
                nameTransliterated: "Chapter One",
                nameTranslated: "First Chapter",
                versesCount: 47,
                chapterNumber: 1,
                nameMeaning: "First",
                chapterSummary: "Summary one",
                chapterSummaryHindi: "सारांश एक"
            )

            let secondChapter = GitaChapter(
                id: 2,
                name: "Chapter Two",
                slug: "chapter-two",
                nameTransliterated: "Chapter Two",
                nameTranslated: "Second Chapter",
                versesCount: 72,
                chapterNumber: 2,
                nameMeaning: "Second",
                chapterSummary: "Summary two",
                chapterSummaryHindi: "सारांश दो"
            )
        let repository = MockGitaRepository()
        repository.chapterResult = .success([firstChapter,secondChapter])
        let viewModel = GitaViewModel(repository: repository)
        await viewModel.getAllChapter()
        #expect(viewModel.chapters.count == 2)
        #expect(viewModel.chapters.map(\.id) == [1,2])
        #expect(viewModel.viewState == .loaded)
    }
    
    
    @Test func getAllChapter_WhenRetrySucceeds_clearPreviousFailure() async {
        let repository = MockGitaRepository()
        let viewModel = GitaViewModel(repository: repository)
        repository.chapterResult = .failure(NSError(
            domain: "TestError",
            code: 1,
            userInfo: [
                NSLocalizedDescriptionKey: "Request failed"
            ]
        ))
        await viewModel.getAllChapter()
        #expect(viewModel.viewState == .failed("Request failed"))
        #expect(viewModel.isLoading == false)
        let chapter = GitaChapter(
            id: 1,
            name: "Chapter One",
            slug: "chapter-one",
            nameTransliterated: "Chapter One",
            nameTranslated: "First Chapter",
            versesCount: 47,
            chapterNumber: 1,
            nameMeaning: "First",
            chapterSummary: "Summary one",
            chapterSummaryHindi: "सारांश एक"
        )
        repository.chapterResult = .success([chapter])
        await viewModel.getAllChapter()
        #expect(viewModel.viewState == .loaded)
        #expect(viewModel.chapters.count == 1)
        #expect(viewModel.isLoading == false)
    }
}

