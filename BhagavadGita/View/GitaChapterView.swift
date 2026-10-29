import SwiftUI

struct GitaChapterView: View {
    @State private var viewModel: GitaViewModel
    let repository: GitaRepositoryProtocol
    
    init(viewModel: GitaViewModel,repository: GitaRepositoryProtocol) {
        _viewModel = State(initialValue: viewModel)
        self.repository = repository
    }
    
    var body: some View {
        NavigationStack {
            
            Group {
                if viewModel.isLoading {
                    ProgressView()
                        .progressViewStyle(.circular)
                        .scaleEffect(1.5)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(viewModel.chapters) { chapter in
                                NavigationLink {
                                    ChapterDetailView(chapterID: chapter.id ?? 0, repository: repository)
                                } label: {
                                    HStack(spacing: 12) {
                                        Text(String(format: "%02d", chapter.id ?? 0))
                                            .font(.headline)
                                            .foregroundStyle(.secondary)
                                            .frame(width: 44, height: 44)
                                            .background(.quaternary)
                                            .clipShape(RoundedRectangle(cornerRadius: 12))
                                        Text(chapter.name ?? "")
                                            .font(.headline)
                                            .foregroundStyle(.primary)
                                        Spacer()
                                        Image(systemName: "chevron.right")
                                            .font(.caption.weight(.semibold))
                                            .foregroundStyle(.secondary)
                                    }
                                    .padding(12)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .background(.background)
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal, 16)
                    }
                    .background(Color(uiColor: .secondarySystemBackground))
                    .navigationTitle("Bhagavat Gita")
                    .navigationBarTitleDisplayMode(.inline)
                }
            }
        }
        .task {
            await viewModel.getAllChapter()
        }
    }
}

#Preview {
    let container = AppContainer()
    GitaChapterView(viewModel: GitaViewModel(repository: container.gitaRepository), repository: container.gitaRepository)
}
