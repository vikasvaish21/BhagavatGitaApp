//
//  VerseDetailViewModelTest.swift
//  BhagavadGita
//
//  Created by Vikas Vaish on 23/10/26.
//

import Testing
@testable import BhagavadGita
import Foundation

@MainActor

class VerseDetailViewModelTest {
    
    
    @Test func fetchVerseDetail_WhenVerseDetailReturned_loadsVerseDetail() async throws {
        let verseDetail = VerseDetail(id: 1, verseNumber: 1, chapterNumber: 1, slug: "chapter-1-verse-1", text:  "धृतराष्ट्र उवाच\n\nधर्मक्षेत्रे कुरुक्षेत्रे समवेता युयुत्सवः।\n\nमामकाः पाण्डवाश्चैव किमकुर्वत सञ्जय।।1.1।।\n ", transliteration: "dhṛitarāśhtra uvācha\ndharma-kṣhetre kuru-kṣhetre samavetā yuyutsavaḥ\nmāmakāḥ pāṇḍavāśhchaiva kimakurvata sañjaya\n", wordMeanings: "dhṛitarāśhtraḥ uvācha—Dhritarashtra said; dharma-kṣhetre—the land of dharma; kuru-kṣhetre—at Kurukshetra; samavetāḥ—having gathered; yuyutsavaḥ—desiring to fight; māmakāḥ—my sons; pāṇḍavāḥ—the sons of Pandu; cha—and; eva—certainly; kim—what; akurvata—did they do; sañjaya—Sanjay\n", translations: [], commentaries: [])
        let repository = MockGitaRepository()
        repository.verseDetailResult = .success(verseDetail)
        let viewModel = VerseDetailViewModel(repository: repository)
        await viewModel.fetchVerseDetail(chapterId: 1, verseNumber: 1)
        #expect(viewModel.verseDetail?.verseNumber == 1)
        #expect(viewModel.verseDetail?.slug == "chapter-1-verse-1")
        #expect(viewModel.verseDetail?.text == "धृतराष्ट्र उवाच\n\nधर्मक्षेत्रे कुरुक्षेत्रे समवेता युयुत्सवः।\n\nमामकाः पाण्डवाश्चैव किमकुर्वत सञ्जय।।1.1।।\n ")
    }
    
}
