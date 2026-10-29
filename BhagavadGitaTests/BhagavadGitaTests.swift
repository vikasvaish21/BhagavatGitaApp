//
//  BhagavadGitaTests.swift
//  BhagavadGitaTests
//
//  Created by Vikas Vaish on 20/10/26.
//

import Testing
@testable import BhagavadGita
import Foundation

@MainActor
struct BhagavadGitaTests {

    @Test
    func intialStateIsIdleAllChapters() {
        let repository = MockGitaRepository()
        let viewModel = GitaViewModel(repository: repository)
        
        #expect(viewModel.chapters.isEmpty)
        #expect(viewModel.isLoading == false)
        if case .idle = viewModel.viewState {
            
        } else {
            Issue.record("Expected idle state")
        }
    }
    
    @Test
    func getAllChapter_WhenSuccessful_loadsChapter() async {
        let expectedChapter = GitaChapter(id: 1, name: "Arjuna Vishada Yoga", slug: "arjuna-vishada-yoga", nameTransliterated: "Arjuna Vishada Yoga", nameTranslated: "The Yoga of Arjuna's Grief", versesCount: 47, chapterNumber: 1, nameMeaning: "Arjuna's Sorrow", chapterSummary: "Summary of chapter one", chapterSummaryHindi: "अध्याय एक का सारांश")
        let repository = MockGitaRepository()
        repository.chapterResult = .success([expectedChapter])
        let viewModel = GitaViewModel(repository: repository)
        await viewModel.getAllChapter()
        
        #expect(viewModel.chapters.count == 1)
        #expect(viewModel.chapters.first?.id == 1)
        #expect(viewModel.viewState == .loaded)
        #expect(viewModel.chapters.first?.name == "Arjuna Vishada Yoga")
        #expect(viewModel.isLoading == false)
        
        if case .loaded = viewModel.viewState {
            
        } else {
            Issue.record("Expected loaded state")
        }
        
    }
    
    @Test func getAllChapter_WhenResponseIsEmpty_setsEmptyState() async {
        let repository = MockGitaRepository()
        repository.chapterResult = .success([])
        let viewModel = GitaViewModel(repository: repository)
        await viewModel.getAllChapter()
        #expect(viewModel.chapters.isEmpty)
        #expect(viewModel.isLoading == false)
        if case .empty = viewModel.viewState {
            
        } else {
            Issue.record("Expected empty state")
        }
    }
    
    @Test func getAllChapter_WhenRepositoryFail_setsFailedState() async throws {
        let repository = MockGitaRepository()
        let expectedError = NSError(domain: "TestError", code: 1, userInfo: [NSLocalizedDescriptionKey: "Something went wrong"])
        repository.chapterResult = .failure(expectedError)
        let viewModel = GitaViewModel(repository: repository)
        await viewModel.getAllChapter()
        #expect(viewModel.isLoading == false)
        if case .failed(let message) = viewModel.viewState {
            #expect(message == "Something went wrong")
        } else {
            Issue.record("Expected failed state")
        }
        
    }
    
    
    @Test func testLoadingState() async throws {
        let repository = MockGitaRepository()
        repository.showDelay = true
        let viewModel = GitaViewModel(repository: repository)
       
        let task = Task {
            await viewModel.getAllChapter()
        }
        
        await withCheckedContinuation { continuation in
            repository.onFetchedStarted = {
                continuation.resume()
            }
        }
        
        #expect(viewModel.viewState == .loading)
        #expect(viewModel.isLoading == true)
        await task.value
        #expect(viewModel.isLoading == false)
    }
    
    
    @Test func intialStateIsIdleOfChapterDetailViewModel() async throws {
        let repository = MockGitaRepository()
        let viewModel = ChapterDetailViewModel(repository: repository)
        #expect(viewModel.chapterDetail == nil)
        #expect(viewModel.isLoading == false)
        if case .idle = viewModel.viewState {
            
        } else {
            Issue.record("Expected idle state")
        }
    }
    
    @Test
    func getChapterDetail_WhenSuccessful_loadsChapter() async {
        let repository = MockGitaRepository()
        let chapterDetail = ChapterDetails(id: 5, name: "कर्मसंन्यासयोग", slug:  "chapter-5-karma-sanyasa-yoga", nameTransliterated: "Karm Sanyās Yog", nameTranslated: "Karma Sanyasa Yoga", versesCount: 29, chapterNumber: 5, nameMeaning: "Path of Renunciation", chapterSummary: "The fifth chapter of the Bhagavad Gita is \"Karma Sanyasa Yoga\". In this chapter, Krishna compares the paths of renunciation in actions (Karma Sanyas) and actions with detachment (Karma Yoga) and explains that both are means to reach the same goal and we can choose either. A wise person should perform his/her worldly duties without attachment to the fruits of his/her actions and dedicate them to God. This way they remain unaffected by sin and eventually attain liberation.", chapterSummaryHindi: "भगवद गीता का पांचवा अध्याय कर्मसन्यासयोग योग है। इस अध्याय में श्रीकृष्ण ने कर्मयोग और कर्मसन्यासयोग कि तुलना करते हुआ यह बतलाया है कि यह दोनों मार्ग एक ही लक्ष्य तक पहुँचने के माध्यम हैं। इसलिए हम इनमें से किसी भी मार्ग का चुनाव कर सकते हैं। एक बुद्धिमान व्यक्ति को अपने कर्मों को भगवान को समर्पित करते हुए अथवा उनके फल कि चिंता करे बिना अपने सांसारिक कर्तव्यों का पालन करते रहना चाहिए। इस तरह वे पाप से अप्रभावित रहते हैं और अंततः मुक्ति प्राप्त करते हैं।")
        repository.chapterDetailResult = .success(chapterDetail)
        let viewModel = ChapterDetailViewModel(repository: repository)
        await viewModel.fetchChapterDetails(chapterID: 1)
        #expect(viewModel.chapterDetail != nil)
        #expect(viewModel.chapterDetail?.chapterNumber == 5)
        #expect(viewModel.chapterDetail?.versesCount == 29)
    }
    
    @Test func getChapterDetail_WhenResponseIsEmpty_setsEmptyState() async {
        let repository = MockGitaRepository()
        repository.chapterDetailResult = .failure(NSError(domain: "TestError", code: 1))
        let viewModel = ChapterDetailViewModel(repository: repository)
        await viewModel.fetchChapterDetails(chapterID: 1)
        #expect(viewModel.chapterDetail == nil)
        #expect(viewModel.isLoading == false)
        if case .failed = viewModel.viewState {
            
        } else {
            Issue.record("Expected empty state")
        }
    }
    
    @Test func getChapterDetail_WhenRepositoryFail_setsFailedState() async throws {
        let repository = MockGitaRepository()
        let expectedError = NSError(domain: "TestError", code: 1, userInfo: [NSLocalizedDescriptionKey: "Something went wrong"])
        repository.chapterDetailResult = .failure(expectedError)
        let viewModel = ChapterDetailViewModel(repository: repository)
        await viewModel.fetchChapterDetails(chapterID: 5)
        #expect(viewModel.isLoading == false)
        if case .failed(let message) = viewModel.viewState {
            #expect(message == "Something went wrong")
        } else {
            Issue.record("Expected failed state")
        }
        
    }
    
    @Test
    func testLoadingStateForChapterDetail() async throws {
        let repository = MockGitaRepository()
        repository.showDelay = true
        let viewModel = ChapterDetailViewModel(repository: repository)
       
        let task = Task {
            await viewModel.fetchChapterDetails(chapterID: 1)
        }
        
        await withCheckedContinuation { continuation in
            repository.onFetchedStarted = {
                continuation.resume()
            }
        }
        
        #expect(viewModel.viewState == .loading)
        #expect(viewModel.isLoading == true)
        await task.value
        #expect(viewModel.isLoading == false)
    }
    
}

