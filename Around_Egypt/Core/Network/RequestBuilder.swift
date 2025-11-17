//
//  RequestBuilder.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 17/11/2025.
//

import Foundation

struct RequestBuilder {
    static func build(endpoint: Endpoint, baseURL: URL) throws -> URLRequest {
        var url = baseURL.appendingPathComponent(endpoint.path)
        
        if let query = endpoint.queryItems, !query.isEmpty {
            var components = URLComponents(url: url, resolvingAgainstBaseURL: false)!
            components.queryItems = query.map { URLQueryItem(name: $0.key, value: $0.value) }
            url = components.url!
        
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = endpoint.method.rawValue
        
        if let body = endpoint.body {
            let encoder = JSONEncoder()
            encoder.outputFormatting = [.prettyPrinted,.sortedKeys]
            request.httpBody = try JSONSerialization.data(withJSONObject: body, options: [.prettyPrinted, .sortedKeys])
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        }
        
        endpoint.headers?.forEach { request.setValue($0.value, forHTTPHeaderField: $0.key) }
        
        return request
    }
}

struct AnyEncodable: Encodable {
    private let encodeFunc: (Encoder) throws -> Void
    init(_ encodable: Encodable) { encodeFunc = encodable.encode }
    func encode(to encoder: Encoder) throws { try encodeFunc(encoder) }
}
