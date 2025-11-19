//
//  MockNetworkClient.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 19/11/2025.
//

import Foundation
@testable import Around_Egypt

class MockNetworkClient: NetworkClient {
    var mockResponse: Any?
    var shouldThrowError = false
    var errorToThrow: Error = NetworkError.invalidResponse

    var requestCalled = false
    var lastEndpoint: Endpoint?

    func request<T: Decodable>(endpoint: Endpoint) async throws -> BaseModel<T> {
        requestCalled = true
        lastEndpoint = endpoint

        if shouldThrowError {
            throw errorToThrow
        }

        guard let response = mockResponse as? BaseModel<T> else {
            throw NetworkError.decodingError(NSError(domain: "TestError", code: -1))
        }

        return response
    }
}
