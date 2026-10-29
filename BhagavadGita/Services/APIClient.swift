//
//  APIClient.swift
//  MyApp
//
//  Created by Vikas Vaish on 06/10/26.
//

import Foundation

protocol APIClientProtocol: Sendable {
    func request<T: Decodable & Sendable>(endPoint: EndPoints, expected: T.Type) async throws -> T
 }


class APIClient: APIClientProtocol, Sendable {
   
    
    private let session: URLSession
    
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    private func makeDecoder() -> JSONDecoder {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return decoder
    }
    
    func request<T: Decodable & Sendable>(endPoint: EndPoints, expected: T.Type) async throws -> T {
        let url = endPoint.url
        print(url)
        var request = URLRequest(url: url)
        request.timeoutInterval = 30
        request.cachePolicy = .reloadIgnoringLocalCacheData
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.setValue("d61b8c1008msh8a1e6ec8f396d7fp1dd593jsn8a2d76e5a5a3", forHTTPHeaderField: "x-rapidapi-key")
        request.setValue("bhagavad-gita3.p.rapidapi.com", forHTTPHeaderField: "x-rapidapi-host")
        print(curlString(from: request))
        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await session.data(for: request)
        } catch let error as URLError {
            throw NetworkError.networkError(error)
        } catch {
            throw NetworkError.unknown(error)
        }
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        
        guard 200..<300 ~= httpResponse.statusCode else {
            throw NetworkError.statusCode(httpResponse.statusCode)
        }
        
        do {
            let decoded = try makeDecoder().decode(expected.self, from: data)
            return decoded
        } catch {
            print(error)
            throw NetworkError.decodingError(error)
        }
    }
    
    func curlString(from request: URLRequest) -> String {
        var components = ["curl -v"]

        if let method = request.httpMethod {
            components.append("-X \(method)")
        }

        if let url = request.url {
            components.append("'\(url.absoluteString)'")
        }

        for (key, value) in request.allHTTPHeaderFields ?? [:] {
            let safeValue = key.lowercased() == "x-rapidapi-key"
                ? "d61b8c1008msh8a1e6ec8f396d7fp1dd593jsn8a2d76e5a5a3"
                : value

            components.append("-H '\(key): \(safeValue)'")
        }

        return components.joined(separator: " \\\n  ")
    }
}
