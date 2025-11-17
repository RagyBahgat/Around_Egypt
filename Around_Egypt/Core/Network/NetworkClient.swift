//
//  NetworkClient.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 17/11/2025.
//

import Foundation

protocol NetworkClient {
    func request<T: Decodable>(endpoint: Endpoint) async throws -> BaseModel<T>
}
