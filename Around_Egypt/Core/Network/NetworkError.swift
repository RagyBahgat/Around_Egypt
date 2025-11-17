//
//  NetworkError.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 17/11/2025.
//

import Foundation

enum NetworkError: LocalizedError {
    case invalidURL
    case invalidResponse
    case noData
    case decodingError(Error)
    case httpError(Int)
    case networkFailure(Error)
    case timeout
    case noInternetConnection
    case serverError(Int, String?)
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "The URL is invalid."
        case .invalidResponse:
            return "The server response was invalid."
        case .noData:
            return "No data was returned from the server."
        case .decodingError(let error):
            return "Failed to decode the response: \(error.localizedDescription)"
        case .httpError(let statusCode):
            return "HTTP error occurred with status code: \(statusCode)"
        case .networkFailure(let error):
            return "Network request failed: \(error.localizedDescription)"
        case .timeout:
            return "The request timed out."
        case .noInternetConnection:
            return "No internet connection is available."
        case .serverError(let statusCode, let message):
            return message ?? "Server error occurred with status code: \(statusCode)"
        }
    }
}
