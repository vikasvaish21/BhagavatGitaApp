//
//  APIClientTest.swift
//  BhagavadGita
//
//  Created by Vikas Vaish on 23/10/26.
//

import Testing
@testable import BhagavadGita
import Foundation

@Suite(.serialized)
struct APIClientTest {
    
    private struct TestChapter: Decodable, Sendable, Equatable {
        let id : Int
        let name : String
    }
    
    private func makeClient() -> APIClient {
        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [MockURLProtocol.self]
        let session = URLSession(configuration: configuration)
        return APIClient(session: session)
    }
    
    private func makeResponse(statusCode:Int = 200, url: URL? = EndPoints.AllChapters.url) -> HTTPURLResponse {
        HTTPURLResponse(url: url!, statusCode: statusCode, httpVersion: "HTTP/1.1", headerFields: ["Content-Type": "application/json"])!
    }
    
    @Test
    func request_WhenSuccessFul_DecodeResponse() async throws {
        let json = """
    [
        {
            "id": 1,
            "name": "Arjuna Vishada Yoga"
        }
    ]
    """.data(using: .utf8)!
        
        
        MockURLProtocol.requestHandler = { _ in
            (self.makeResponse(), json)}
        let client = makeClient()
        let chapters: [TestChapter] = try await client.request(endPoint: .AllChapters, expected: [TestChapter].self)
        #expect(chapters.count == 1)
        #expect(chapters.first?.id == 1)
        #expect(chapters.first?.name == "Arjuna Vishada Yoga")
    }
    
    @Test
    func request_WhenHttpStatusis404_ThrowsStatusCodeError() async {
        MockURLProtocol.requestHandler = { _ in
            (self.makeResponse(statusCode: 404), Data())}
        
        let client = makeClient()
        do {
            let _ : [TestChapter] = try await client.request(endPoint: .AllChapters, expected: [TestChapter].self)
            Issue.record("Expected  a 404 status code error")
        } catch let error as NetworkError {
            if case .statusCode(let code) = error {
                #expect(code == 404)
            } else {
                Issue.record("Unexpected NetworkError: \(error)")
            }
        } catch {
            Issue.record("Unexpected NetworkError: \(error)")
        }
    }
    
    @Test func request_WhenNetwrkFails_ThrowsNetworkError() async throws {
        MockURLProtocol.requestHandler = { _ in
            throw URLError(.notConnectedToInternet)
        }
        let client = makeClient()
        do {
            let _ : [TestChapter] = try await client.request(endPoint: .AllChapters, expected: [TestChapter].self)
            Issue.record("Expected a network error")
        } catch let error as NetworkError {
            if case .networkError(let uRLError) = error {
                #expect(uRLError.code == .notConnectedToInternet)
            } else {
                Issue.record("UnExpected NetworkError: \(error)")
            }
        } catch {
            Issue.record("UnExpected error: \(error)")
        }
    }
    
}


private final class MockURLProtocol: URLProtocol, @unchecked Sendable {

    nonisolated(unsafe) static var requestHandler:
        ((URLRequest) throws -> (URLResponse, Data))?

    override class func canInit(with request: URLRequest) -> Bool {
        true
    }

    override class func canonicalRequest(
        for request: URLRequest
    ) -> URLRequest {
        request
    }

    override func startLoading() {
        guard let handler = Self.requestHandler else {
            client?.urlProtocol(
                self,
                didFailWithError: URLError(.unknown)
            )
            return
        }

        do {
            let (response, data) = try handler(request)

            client?.urlProtocol(
                self,
                didReceive: response,
                cacheStoragePolicy: .notAllowed
            )

            client?.urlProtocol(self, didLoad: data)
            client?.urlProtocolDidFinishLoading(self)
        } catch {
            client?.urlProtocol(self, didFailWithError: error)
        }
    }

    override func stopLoading() {}
}
