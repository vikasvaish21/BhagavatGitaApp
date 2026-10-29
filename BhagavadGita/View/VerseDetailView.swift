//
//  VerseDetailView.swift
//  BhagavadGita
//
//  Created by Vikas Vaish on 19/10/26.
//

import SwiftUI

struct ListViewModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.system(size: 18.0))
            .fontWeight(.regular)
            .padding([.top, .bottom], 14.0)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding([.leading, .trailing], 10)
    }
}

struct VerseDetailView: View {
    let verseNumber: Int
    let chapterId: Int
    @State private var viewModel: VerseDetailViewModel
    
    init(repository: GitaRepositoryProtocol, verseNumber: Int, chapterId: Int) {
        _viewModel = State(initialValue: VerseDetailViewModel(repository: repository))
        self.verseNumber = verseNumber
        self.chapterId = chapterId
    }
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .center) {
                Text(viewModel.verseDetail?.text ?? "")
                    .font(.system(size: 20.0))
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                
                VStack(alignment: .leading) {
                    NavigationLink {
                        VerseTranslationView(translations: viewModel.verseDetail?.translations)
                    } label: {
                        HStack {
                            Text("Translations")
                                .modifier(ListViewModifier())
                            Image(systemName: "chevron.right")
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(.secondary)
                                .padding(.trailing, 10)
                        }
                        .contentShape(Rectangle())
                        .overlay {
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.black, lineWidth: 1)
                        }
                        .padding(.bottom, 10)
                    }
                    .buttonStyle(.plain)
                    
                    NavigationLink {
                        VerseCommentaryView(commentaries: viewModel.verseDetail?.commentaries)
                    } label: {
                        HStack {
                            Text("Commentaries")
                                .modifier(ListViewModifier())
                            Image(systemName: "chevron.right")
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(.secondary)
                                .padding(.trailing, 10)
                            
                        }
                        .contentShape(Rectangle())
                        .overlay {
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.black, lineWidth: 1)
                        }
                    }
                    .buttonStyle(.plain)
                    Spacer()
                }
                .padding()
            }
            .navigationTitle("श्लोक " + NumberFormatterHelper.devanagariNumber(verseNumber))
            .navigationBarTitleDisplayMode(.inline)
        }
        .task {
            await viewModel.fetchVerseDetail(chapterId: chapterId, verseNumber: verseNumber)
        }
    }
}

#Preview {
    let container = AppContainer()
    VerseDetailView(repository: container.gitaRepository, verseNumber: 1, chapterId: 1)
}
