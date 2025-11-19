//
//  APIEndpointsTests.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 19/11/2025.
//

import XCTest
@testable import Around_Egypt

final class APIEndpointsTests: XCTestCase {
    
    func testRecommendedExperiencesEndpoint() {
        let endpoint = APIEndpoints.recommendedExperiences.endpoint
        
        XCTAssertEqual(endpoint.path, "/api/v2/experiences")
        XCTAssertEqual(endpoint.method, .get)
        XCTAssertEqual(endpoint.queryItems?["filter[recommended]"], "true")
        XCTAssertNil(endpoint.headers)
        XCTAssertNil(endpoint.body)
    }
    
    func testRecentExperiencesEndpoint() {
        let endpoint = APIEndpoints.recentExperiences.endpoint
        
        XCTAssertEqual(endpoint.path, "/api/v2/experiences")
        XCTAssertEqual(endpoint.method, .get)
        XCTAssertNil(endpoint.queryItems)
        XCTAssertNil(endpoint.headers)
        XCTAssertNil(endpoint.body)
    }
    
    func testExperienceDetailsEndpoint() {
        let endpoint = APIEndpoints.experienceDetails(id: "123").endpoint
        
        XCTAssertEqual(endpoint.path, "/api/v2/experiences/123")
        XCTAssertEqual(endpoint.method, .get)
        XCTAssertNil(endpoint.queryItems)
        XCTAssertNil(endpoint.headers)
        XCTAssertNil(endpoint.body)
    }
    
    func testSearchExperiencesEndpoint() {
        let endpoint = APIEndpoints.searchExperiences(query: "pyramids").endpoint
        
        XCTAssertEqual(endpoint.path, "/api/v2/experiences")
        XCTAssertEqual(endpoint.method, .get)
        XCTAssertEqual(endpoint.queryItems?["filter[title]"], "pyramids")
        XCTAssertNil(endpoint.headers)
        XCTAssertNil(endpoint.body)
    }
    
    func testLikeExperienceEndpoint() {
        let endpoint = APIEndpoints.likeExperience(id: "123").endpoint
        
        XCTAssertEqual(endpoint.path, "/api/v2/experiences/123/like")
        XCTAssertEqual(endpoint.method, .post)
        XCTAssertNil(endpoint.queryItems)
        XCTAssertNil(endpoint.headers)
        XCTAssertNil(endpoint.body)
    }
}
