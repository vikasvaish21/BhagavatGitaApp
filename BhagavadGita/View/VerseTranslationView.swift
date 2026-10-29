//
//  VerseTranslationView.swift
//  BhagavadGita
//
//  Created by Vikas Vaish on 20/10/26.
//

import SwiftUI

struct VerseTranslationView: View {
    let translations: [Commentary]?
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack {
                    if let translations = translations {
                        ForEach(translations) { translation in
                            VStack(alignment: .leading) {
                                Text("\(translation.description ?? "")")
                                    .multilineTextAlignment(.leading)
                                    .font(.system(size: 16))
                                    .fontWeight(.regular)
                                    .padding([.top, .bottom], 10)
                                
                                Text("\(translation.authorName ?? "")")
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
            .navigationTitle("Translations")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    VerseTranslationView(translations: [Commentary(id: nil, description: "Dhritarashtra said, \"O Sanjaya, what did my sons and the sons of Pandu do in the Kurukshetra, the field of righteousness, where the entire warring class had assembled?\"", authorName: "Dr. S. Sankaranarayan", language: nil)])
}
