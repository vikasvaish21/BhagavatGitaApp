//
//  ChapterDetailView.swift
//  BhagavadGita
//
//  Created by Vikas Vaish on 19/10/26.
//

import SwiftUI

struct ChapterDetailView: View {
    let chapterID: Int
    private let repository: GitaRepositoryProtocol
    @State private var viewModel: ChapterDetailViewModel
    
    init(chapterID: Int, repository: GitaRepositoryProtocol) {
        self.chapterID = chapterID
        self.repository = repository
        _viewModel = State(initialValue: ChapterDetailViewModel(repository: repository))
    }
   
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack {
                    Text(viewModel.chapterDetail?.chapterSummaryHindi ?? "")
                        .font(.system(size: 16))
                        .fontWeight(.regular)
                        .multilineTextAlignment(.leading)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    Text("Verses")
                        .font(.system(size: 18))
                        .fontWeight(.bold)
                        .padding()
                    if let count = viewModel.chapterDetail?.versesCount, count > 0 {
                        ForEach(1...count, id: \.self) { verse in
                            NavigationLink {
                                VerseDetailView(repository: repository, verseNumber: verse, chapterId: chapterID)
                            } label: {
                                HStack(spacing: 12) {
                                    HStack {
                                        VStack{
                                            Image("book")
                                                .resizable()
                                                .frame(width: 20, height: 20)
                                                .scaledToFill()
                                                .padding(.top, 10)
                                            Text(verse < 10 ?  "0\(verse)": "\(verse)")
                                                .font(.headline)
                                                .foregroundStyle(.black)
                                                .frame(width: 30, height: 20)
                                            }
                                            .frame(width: 40, height: 40)
                                        
                                        
                                        
                                        VStack(alignment: .leading) {
                                            Text("Verse \(verse)")
                                                .font(.system(size: 16))
                                                .fontWeight(.bold)
                                            let verseTitle = "श्लोक " + NumberFormatterHelper.devanagariNumber(verse)
                                            Text(verbatim: verseTitle)
                                                .font(.system(size: 14))
                                                .fontWeight(.regular)
                                            
                                            Text("Tap to read the Sanskrit verse and its meaning.")
                                                .font(.system(size: 10))
                                                .fontWeight(.regular)
                                            
                                        }
                                    }
                                    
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
                }
                .padding()
            }
            .navigationTitle(viewModel.chapterDetail?.name ?? "")
            .navigationBarTitleDisplayMode(.inline)
        }
        .task {
            await viewModel.fetchChapterDetails(chapterID: self.chapterID)
        }
    }
}

#Preview {
    let container = AppContainer()
    ChapterDetailView(chapterID: 1, repository: container.gitaRepository)
}
