//
//  RequestBuilderTests.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 19/11/2025.
//

import XCTest
@testable import Around_Egypt

final class RequestBuilderTests: XCTestCase {
    
    var baseURL: URL!
    
    override func setUp() {
        super.setUp()
        baseURL = URL(string: "https://api.example.com")!
    }
    
    override func tearDown() {
        baseURL = nil
        super.tearDown()
    }
    
    func testBuildRequestWithPath() throws {
        let endpoint = Endpoint(path: "/experience/123", method: .get)
        
        let request = try RequestBuilder.build(endpoint: endpoint, baseURL: baseURL)
        
        XCTAssertEqual(request.url?.absoluteString, "https://api.example.com/experience/123")
        XCTAssertEqual(request.httpMethod, "GET")
    }
    
    
    func testBuildRequestWithAllHTTPMethods() throws {
        let methods: [HTTPMethod] = [.get, .post, .put, .delete, .patch]
        
        for method in methods {
            let endpoint = Endpoint(path: "/experiences", method: method)
            let request = try RequestBuilder.build(endpoint: endpoint, baseURL: baseURL)
            XCTAssertEqual(request.httpMethod, method.rawValue)
        }
    }
    
    func testBuildRequestWithQueryParameters() throws {
        let endpoint = Endpoint(
            path: "/experiences",
            method: .get,
            queryItems: ["page": "1", "limit": "10"]
        )
        let request = try RequestBuilder.build(endpoint: endpoint, baseURL: baseURL)
        let urlString = request.url?.absoluteString ?? ""
        
        XCTAssertTrue(urlString.contains("page=1"))
        XCTAssertTrue(urlString.contains("limit=10"))
    }
    
    func testBuildRequestWithNilOrEmptyQueryParameters() throws {
        let nilEndpoint = Endpoint(path: "/experiences", method: .get, queryItems: nil)
        let emptyEndpoint = Endpoint(path: "/experiences", method: .get, queryItems: [:])
        
        let nilRequest = try RequestBuilder.build(endpoint: nilEndpoint, baseURL: baseURL)
        let emptyRequest = try RequestBuilder.build(endpoint: emptyEndpoint, baseURL: baseURL)
        
        XCTAssertFalse(nilRequest.url?.absoluteString.contains("?") ?? false)
        XCTAssertFalse(emptyRequest.url?.absoluteString.contains("?") ?? false)
    }
    
    func testBuildRequestWithJSONBody() throws {
        let body: [String: Any] = [
            "name": "Saqara",
            "age": 7000
        ]
        let endpoint = Endpoint(path: "/places", method: .post, body: body)
        let request = try RequestBuilder.build(endpoint: endpoint, baseURL: baseURL)
        
        XCTAssertNotNil(request.httpBody)
        XCTAssertEqual(request.value(forHTTPHeaderField: "Content-Type"), "application/json")
        
        let json = try JSONSerialization.jsonObject(with: request.httpBody!) as? [String: Any]
        XCTAssertEqual(json?["name"] as? String, "Saqara")
        XCTAssertEqual(json?["age"] as? Int, 7000)
    }
    
    func testBuildRequestWithNilBody() throws {
        let endpoint = Endpoint(path: "/experiences", method: .get, body: nil)
        let request = try RequestBuilder.build(endpoint: endpoint, baseURL: baseURL)
        
        XCTAssertNil(request.httpBody)
    }
    
    func testBuildRequestWithHeaders() throws {
        let endpoint = Endpoint(
            path: "/experiences",
            method: .get,
            headers: [
                "Authorization": "token123",
                "Accept": "application/json"
            ]
        )
        let request = try RequestBuilder.build(endpoint: endpoint, baseURL: baseURL)
        
        XCTAssertEqual(request.value(forHTTPHeaderField: "Authorization"), "token123")
        XCTAssertEqual(request.value(forHTTPHeaderField: "Accept"), "application/json")
    }
    
    func testBuildRequestWithNilHeaders() throws {
        let endpoint = Endpoint(path: "/experiences", method: .get, headers: nil)
        let request = try RequestBuilder.build(endpoint: endpoint, baseURL: baseURL)
        
        XCTAssertNil(request.value(forHTTPHeaderField: "Authorization"))
    }
    
    func testAnyEncodable() throws {
        struct TestStruct: Codable, Equatable {
            let name: String
            let age: Int
        }
        
        let value = TestStruct(name: "Saqara", age: 30)
        let encodable = AnyEncodable(value)
        let encoder = JSONEncoder()
        let data = try encoder.encode(encodable)
        let decoded = try JSONDecoder().decode(TestStruct.self, from: data)
        
        XCTAssertEqual(decoded, value)
    }
}
