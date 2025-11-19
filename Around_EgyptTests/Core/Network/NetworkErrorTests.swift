//
//  NetworkErrorTests.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 19/11/2025.
//

import XCTest
@testable import Around_Egypt

final class NetworkErrorTests: XCTestCase {

    // MARK: - Error Description Tests

    func testInvalidURLErrorDescription() {
        let error = NetworkError.invalidURL
        XCTAssertEqual(error.errorDescription, "The URL is invalid.")
    }

    func testInvalidResponseErrorDescription() {
        let error = NetworkError.invalidResponse
        XCTAssertEqual(error.errorDescription, "The server response was invalid.")
    }

    func testNoDataErrorDescription() {
        let error = NetworkError.noData
        XCTAssertEqual(error.errorDescription, "No data was returned from the server.")
    }

    func testDecodingErrorDescription() {
        let underlyingError = NSError(domain: "TestDomain", code: 100, userInfo: [NSLocalizedDescriptionKey: "Test decoding failure"])
        let error = NetworkError.decodingError(underlyingError)

        XCTAssertNotNil(error.errorDescription)
        XCTAssertTrue(error.errorDescription?.contains("Failed to decode the response") ?? false)
    }

    func testHTTPErrorDescription() {
        let error = NetworkError.httpError(404)

        XCTAssertEqual(error.errorDescription, "HTTP error occurred with status code: 404")
    }

    func testNetworkFailureErrorDescription() {
        let underlyingError = NSError(domain: "TestDomain", code: 200, userInfo: [NSLocalizedDescriptionKey: "Connection lost"])
        let error = NetworkError.networkFailure(underlyingError)

        XCTAssertNotNil(error.errorDescription)
        XCTAssertTrue(error.errorDescription?.contains("Network request failed") ?? false)
    }

    func testTimeoutErrorDescription() {
        let error = NetworkError.timeout

        XCTAssertEqual(error.errorDescription, "The request timed out.")
    }

    func testNoInternetConnectionErrorDescription() {
        let error = NetworkError.noInternetConnection

        XCTAssertEqual(error.errorDescription, "No internet connection is available.")
    }

    func testServerErrorDescription() {
        let error = NetworkError.serverError(500, "Server error occurred with status code: 500")

        XCTAssertEqual(error.errorDescription, "Server error occurred with status code: 500")
    }

    func testCommonHTTPStatusCodes() {
           
        let error400 = NetworkError.httpError(400)
        let error401 = NetworkError.httpError(401)
        let error403 = NetworkError.httpError(403)
        let error404 = NetworkError.httpError(404)

         
        XCTAssertNotNil(error400.errorDescription)
        XCTAssertNotNil(error401.errorDescription)
        XCTAssertNotNil(error403.errorDescription)
        XCTAssertNotNil(error404.errorDescription)
    }

    func testCommonServerStatusCodes() {
           
        let error500 = NetworkError.serverError(500, "Server error occurred with status code: 500")
        let error502 = NetworkError.serverError(502, "Server error occurred with status code: 502")
        let error503 = NetworkError.serverError(503, "Server error occurred with status code: 503")

         
        XCTAssertNotNil(error500.errorDescription)
        XCTAssertNotNil(error502.errorDescription)
        XCTAssertNotNil(error503.errorDescription)
    }
    
    func testServerError_WithNilMessage_ReturnsDefaultMessage() {
        let error = NetworkError.serverError(500, nil)
        
        XCTAssertEqual(error.errorDescription,"Server error occurred with status code: 500")
    }

    func testErrorConformsToLocalizedError() {
        let error: LocalizedError = NetworkError.noData

        XCTAssertNotNil(error.errorDescription)
    }

    func testAllErrorsHaveNonEmptyDescriptions() {
        let errors: [NetworkError] = [
            .invalidURL,
            .invalidResponse,
            .noData,
            .timeout,
            .noInternetConnection,
            .httpError(404),
            .serverError(500, "Server error occurred with status code: 500"),
            .decodingError(NSError(domain: "Test", code: 1)),
            .networkFailure(NSError(domain: "Test", code: 1))
        ]

        for error in errors {
            XCTAssertFalse(error.errorDescription?.isEmpty ?? true, "Error description should not be empty for \(error)")
        }
    }
}
