//
//  APIError.swift
//  MyApp
//
//  Created by Vikas Vaish on 06/10/26.
//

import Foundation

enum NetworkError: LocalizedError {
    case invalidURL
    case invalidResponse
    case statusCode(Int)
    case networkError(URLError)
    case decodingError(Error)
    case unknown(Error)
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .invalidResponse:
            return "invalid server response"
        case .statusCode(let code):
            return "Server returned status code: \(code)"
        case .decodingError:
            return "Failed to decode response"
        case .unknown(let error):
            return error.localizedDescription
        case .networkError(let error):
            return error.localizedDescription
        }
    }
}
