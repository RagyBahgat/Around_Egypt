//
//  DefaultNetworkClient.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 17/11/2025.
//

import Foundation

final class DefaultNetworkClient: NetworkClient {
    private let session: URLSession
    private let configuration: NetworkConfiguration
    
    init(
        configuration: NetworkConfiguration = .default,
        session: URLSession = .shared
    ) {
        self.configuration = configuration
        self.session = session
    }
    
    func request<T: Decodable>(endpoint: Endpoint) async throws -> BaseModel<T> {
        let request = try buildRequest(from: endpoint)
        
        let (data, response) = try await session.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            if let errorResponse = try? JSONDecoder().decode(BaseModel<T>.self, from: data) {
                throw NetworkError.serverError(
                    errorResponse.meta?.code ?? httpResponse.statusCode,
                    errorResponse.meta?.errors?[0].message
                )
            }
            throw NetworkError.httpError(httpResponse.statusCode)
        }
        
        do {
            let decodedResponse = try JSONDecoder().decode(BaseModel<T>.self, from: data)
            return decodedResponse
        } catch {
            print("❌ [Network] Decoding Error: \(error)")
            if let jsonString = String(data: data, encoding: .utf8) {
                print("📄 [Network] Raw Response: \(jsonString)")
            }
            throw NetworkError.decodingError(error)
        }
    }
    
    private func buildRequest(from endpoint: Endpoint) throws -> URLRequest {
        let url = try buildURL(from: endpoint)
        var request = URLRequest(url: url)
        request.httpMethod = endpoint.method.rawValue
        request.timeoutInterval = configuration.timeout
        
        // Add default headers
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        // Add custom headers (will override defaults if same key)
        endpoint.headers?.forEach { key, value in
            request.setValue(value, forHTTPHeaderField: key)
        }
        
        // Add body if needed - THROW instead of swallowing error
        if let body = endpoint.body {
            do {
                request.httpBody = try JSONSerialization.data(withJSONObject: body, options: [])
            } catch {
                print("❌ [Network] Body Encoding Error: \(error)")
                throw NetworkError.decodingError(error)
            }
        }
        
        return request
    }
    
    private func buildURL(from endpoint: Endpoint) throws -> URL {
        guard let url = URL(string: configuration.baseURL + endpoint.path) else {
            throw NetworkError.invalidURL
        }
        
        guard var components = URLComponents(url: url, resolvingAgainstBaseURL: true) else {
            throw NetworkError.invalidURL
        }
        
        if let queryItems = endpoint.queryItems {
            components.queryItems = queryItems.map { URLQueryItem(name: $0.key, value: $0.value) }
        }
        
        guard let finalURL = components.url else {
            throw NetworkError.invalidURL
        }
        
        return finalURL
    }
}
