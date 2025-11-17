//
//  Endpoint.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 17/11/2025.
//

import Foundation

struct Endpoint {
    let path: String
    let method: HTTPMethod
    let headers: [String: String]?
    let body: [String: Any]?
    let queryItems: [String: String]?
    
    init(
        path: String,
        method: HTTPMethod,
        headers: [String: String]? = nil,
        body: [String: Any]? = nil,
        queryItems: [String: String]? = nil
    ) {
        self.path = path
        self.method = method
        self.headers = headers
        self.body = body
        self.queryItems = queryItems
    }
}
