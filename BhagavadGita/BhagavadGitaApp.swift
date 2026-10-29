import SwiftUI

@main struct BhagavadGitaApp: App {
    private let container = AppContainer()
    var body: some Scene {
        WindowGroup {
            GitaChapterView(viewModel: GitaViewModel(repository: container.gitaRepository), repository: container.gitaRepository)
        }
    }
}
