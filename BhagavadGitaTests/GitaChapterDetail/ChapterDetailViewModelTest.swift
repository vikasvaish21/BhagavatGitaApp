//
//  ChapterDetailViewModelTest.swift
//  BhagavadGita
//
//  Created by Vikas Vaish on 23/10/26.
//

import Testing
@testable import BhagavadGita

import Foundation
@MainActor
class ChapterDetailViewModelTest {
    @Test func fetchChapterDetails_WhenChapterDetailReturned_loadsChapterDetail() async throws {
        let chapterDetail = ChapterDetails(id: 5, name: "कर्मसंन्यासयोग", slug:  "chapter-5-karma-sanyasa-yoga", nameTransliterated: "Karm Sanyās Yog", nameTranslated: "Karma Sanyasa Yoga", versesCount: 29, chapterNumber: 5, nameMeaning: "Path of Renunciation", chapterSummary: "The fifth chapter of the Bhagavad Gita is \"Karma Sanyasa Yoga\". In this chapter, Krishna compares the paths of renunciation in actions (Karma Sanyas) and actions with detachment (Karma Yoga) and explains that both are means to reach the same goal and we can choose either. A wise person should perform his/her worldly duties without attachment to the fruits of his/her actions and dedicate them to God. This way they remain unaffected by sin and eventually attain liberation.", chapterSummaryHindi: "भगवद गीता का पांचवा अध्याय कर्मसन्यासयोग योग है। इस अध्याय में श्रीकृष्ण ने कर्मयोग और कर्मसन्यासयोग कि तुलना करते हुआ यह बतलाया है कि यह दोनों मार्ग एक ही लक्ष्य तक पहुँचने के माध्यम हैं। इसलिए हम इनमें से किसी भी मार्ग का चुनाव कर सकते हैं। एक बुद्धिमान व्यक्ति को अपने कर्मों को भगवान को समर्पित करते हुए अथवा उनके फल कि चिंता करे बिना अपने सांसारिक कर्तव्यों का पालन करते रहना चाहिए। इस तरह वे पाप से अप्रभावित रहते हैं और अंततः मुक्ति प्राप्त करते हैं।")
        let repository = MockGitaRepository()
        
        repository.chapterDetailResult = .success(chapterDetail)
        let viewModel = ChapterDetailViewModel(repository: repository)
        await viewModel.fetchChapterDetails(chapterID: 5)
        #expect(viewModel.chapterDetail?.chapterNumber == 5)
        #expect(viewModel.chapterDetail?.name == "कर्मसंन्यासयोग")
        #expect(viewModel.chapterDetail?.versesCount == 29)
        
    }
    
    @Test func getChapterDetail_WhenRetrySucceeds_clearPreviousFailure() async {
        let repository = MockGitaRepository()
        let viewModel = ChapterDetailViewModel(repository: repository)
        repository.chapterDetailResult = .failure(NSError(
            domain: "TestError",
            code: 1,
            userInfo: [
                NSLocalizedDescriptionKey: "Request failed"
            ]
        ))
        await viewModel.fetchChapterDetails(chapterID: 1)
        #expect(viewModel.viewState == .failed("Request failed"))
        #expect(viewModel.isLoading == false)
        let chapterDetail = ChapterDetails(id: 5, name: "कर्मसंन्यासयोग", slug:  "chapter-5-karma-sanyasa-yoga", nameTransliterated: "Karm Sanyās Yog", nameTranslated: "Karma Sanyasa Yoga", versesCount: 29, chapterNumber: 5, nameMeaning: "Path of Renunciation", chapterSummary: "The fifth chapter of the Bhagavad Gita is \"Karma Sanyasa Yoga\". In this chapter, Krishna compares the paths of renunciation in actions (Karma Sanyas) and actions with detachment (Karma Yoga) and explains that both are means to reach the same goal and we can choose either. A wise person should perform his/her worldly duties without attachment to the fruits of his/her actions and dedicate them to God. This way they remain unaffected by sin and eventually attain liberation.", chapterSummaryHindi: "भगवद गीता का पांचवा अध्याय कर्मसन्यासयोग योग है। इस अध्याय में श्रीकृष्ण ने कर्मयोग और कर्मसन्यासयोग कि तुलना करते हुआ यह बतलाया है कि यह दोनों मार्ग एक ही लक्ष्य तक पहुँचने के माध्यम हैं। इसलिए हम इनमें से किसी भी मार्ग का चुनाव कर सकते हैं। एक बुद्धिमान व्यक्ति को अपने कर्मों को भगवान को समर्पित करते हुए अथवा उनके फल कि चिंता करे बिना अपने सांसारिक कर्तव्यों का पालन करते रहना चाहिए। इस तरह वे पाप से अप्रभावित रहते हैं और अंततः मुक्ति प्राप्त करते हैं।")
        repository.chapterDetailResult = .success(chapterDetail)
        await viewModel.fetchChapterDetails(chapterID: 1)
        #expect(viewModel.viewState == .loaded)
        #expect(viewModel.chapterDetail?.versesCount == 29)
        #expect(viewModel.isLoading == false)
    }
}
