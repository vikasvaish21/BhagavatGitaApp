//
//  NumberFormatter.swift
//  BhagavadGita
//
//  Created by Vikas Vaish on 19/10/26.
//

import Foundation

enum NumberFormatterHelper {
    static func devanagariNumber(_ number: Int) -> String {
        let digits = ["०", "१", "२", "३", "४", "५", "६", "७", "८", "९"]
        
        return String(number).map { character in
            guard let digit = character.wholeNumberValue else {
                return String(character)
            }
            return digits[digit]
        }.joined()
    }
}

enum ViewState: Equatable {
    case idle
    case loading
    case loaded
    case empty
    case failed(String)
}
