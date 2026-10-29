//
//  VerseCommentaryView.swift
//  BhagavadGita
//
//  Created by Vikas Vaish on 20/10/26.
//

import SwiftUI

struct VerseCommentaryView: View {
    let commentaries: [Commentary]?
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack {
                    if let commentaries = commentaries {
                        ForEach(commentaries) { comment in
                            VStack(alignment: .leading) {
                                Text("\(comment.description ?? "")")
                                    .multilineTextAlignment(.leading)
                                    .font(.system(size: 16))
                                    .fontWeight(.regular)
                                    .padding([.top, .bottom], 10)
                                
                                Text("\(comment.authorName ?? "")")
                                    .multilineTextAlignment(.leading)
                                    .font(.system(size: 16))
                                    .fontWeight(.bold)
                                    .padding(.bottom, 4)
                            }
                            .padding([.trailing, .leading], 10)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .overlay {
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.black, lineWidth: 1)
                            }
                            
                        }
                    }
                }
                .padding([.trailing, .leading], 10)
            }
            .navigationTitle("Commentaries")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    VerseCommentaryView(commentaries: [Commentary(id: nil, description: "Dhritarashtra said, \"O Sanjaya, what did my sons and the sons of Pandu do in the Kurukshetra, the field of righteousness, where the entire warring class had assembled?\"", authorName: "Dr. S. Sankaranarayan", language: nil)])
}
