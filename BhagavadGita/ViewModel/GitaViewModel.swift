//
//  GitaViewModel.swift
//  MyApp
//
//  Created by Vikas Vaish on 06/10/26.
//

import SwiftUI
import Foundation

@Observable
@MainActor

class GitaViewModel {
    private let repository: GitaRepositoryProtocol
    var chapters = [GitaChapter]()
    var viewState: ViewState = .idle
    var isLoading = false
    init(repository: GitaRepositoryProtocol) {
        self.repository = repository
    }
    
    func getAllChapter() async {
        viewState = .loading
        isLoading = true
        defer {
            isLoading = false
        }
        do {
            chapters = try await repository.fetchAllChapter()
            viewState = chapters.isEmpty ? .empty : .loaded
        } catch {
            viewState = .failed(error.localizedDescription)
        }
    }
}
