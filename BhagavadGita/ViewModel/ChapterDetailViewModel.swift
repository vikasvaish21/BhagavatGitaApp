//
//  ChapterDetailViewModel.swift
//  BhagavadGita
//
//  Created by Vikas Vaish on 19/10/26.
//

import SwiftUI
import Foundation

@Observable
@MainActor

final class ChapterDetailViewModel {
    private let repository: GitaRepositoryProtocol
    var chapterDetail: ChapterDetails? = nil
    var viewState: ViewState = .idle
    var isLoading = false
    
    init(repository: GitaRepositoryProtocol) {
        self.repository = repository
    }
    
    func fetchChapterDetails(chapterID: Int) async {
        viewState = .loading
        isLoading = true
        defer {
            isLoading = false
        }
        do {
            let chapterDetail = try await repository.fetchChapterDetail(chapterId: chapterID)
            self.chapterDetail = chapterDetail
            viewState = chapterDetail == nil ? .empty : .loaded
        } catch {
            viewState = .failed(error.localizedDescription)
        }
    }
}
