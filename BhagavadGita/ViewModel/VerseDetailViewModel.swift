//
//  VerseDetailViewModel.swift
//  BhagavadGita
//
//  Created by Vikas Vaish on 19/10/26.
//

import Foundation
import SwiftUI

@Observable
@MainActor

class VerseDetailViewModel {
    private let repository: GitaRepositoryProtocol
    var verseDetail: VerseDetail? = nil
    
    init(repository: GitaRepositoryProtocol) {
        self.repository = repository
    }
    
    
    func fetchVerseDetail(chapterId: Int, verseNumber: Int) async {
        do {
            let verseDetail = try await repository.fetchVerseDetail(chapterId: chapterId, verseNumber: verseNumber)
            self.verseDetail = verseDetail
        } catch {
            
        }
    }
}
