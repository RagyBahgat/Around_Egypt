//
//  ExperienceServiceTests.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 19/11/2025.
//

import XCTest
@testable import Around_Egypt

final class ExperienceServiceTests: XCTestCase {
    
    var sut: ExperienceService!
    var mockNetworkClient: MockNetworkClient!
    
    override func setUp() {
        super.setUp()
        mockNetworkClient = MockNetworkClient()
        sut = ExperienceService(networkClient: mockNetworkClient)
    }
    
    override func tearDown() {
        sut = nil
        mockNetworkClient = nil
        super.tearDown()
    }
    
    func testFetchRecommendedExperiences() async throws {
        let experiences = [createMockExperience(id: "1", title: "Recommended 1")]
        mockNetworkClient.mockResponse = BaseModel(meta: Meta(code: 200, errors: nil, exception: nil), data: experiences)
        
        let result = try await sut.fetchRecommendedExperiences()
        
        XCTAssertEqual(result.count, 1)
        XCTAssertEqual(result[0].id, "1")
        XCTAssertEqual(mockNetworkClient.lastEndpoint?.path, APIEndpoints.recommendedExperiences.endpoint.path)
    }
    
    func testFetchRecentExperiences() async throws {
        let experiences = [createMockExperience(id: "10", title: "Recent 1")]
        mockNetworkClient.mockResponse = BaseModel(meta: Meta(code: 200, errors: nil, exception: nil), data: experiences)
        
        let result = try await sut.fetchRecentExperiences()
        XCTAssertEqual(result.count, 1)
        XCTAssertEqual(mockNetworkClient.lastEndpoint?.path, APIEndpoints.recentExperiences.endpoint.path)
        
        mockNetworkClient.mockResponse = BaseModel(meta: Meta(code: 200, errors: nil, exception: nil), data: [Experience]())
        let emptyResult = try await sut.fetchRecentExperiences()
        XCTAssertTrue(emptyResult.isEmpty)
    }
    
    func testFetchExperienceDetails() async throws {
        let experience = createMockExperience(id: "test-123", title: "Great Pyramid")
        mockNetworkClient.mockResponse = BaseModel(meta: Meta(code: 200, errors: nil, exception: nil), data: experience)
        
        let result = try await sut.fetchExperienceDetails(id: "test-123")
        
        XCTAssertEqual(result.id, "test-123")
        XCTAssertTrue(mockNetworkClient.lastEndpoint?.path.contains("test-123") ?? false)
    }
    
    func testSearchExperiences() async throws {
        let experiences = [createMockExperience(id: "20", title: "Pyramid of Giza")]
        mockNetworkClient.mockResponse = BaseModel(meta: Meta(code: 200, errors: nil, exception: nil), data: experiences)
        
        let result = try await sut.searchExperiences(query: "pyramid")
        XCTAssertEqual(result.count, 1)
        XCTAssertTrue(result[0].title!.contains("Pyramid"))
    
        mockNetworkClient.mockResponse = BaseModel(meta: Meta(code: 200, errors: nil, exception: nil), data: [Experience]())
        let emptyResult = try await sut.searchExperiences(query: "")
        XCTAssertTrue(emptyResult.isEmpty)
    }
        
    func testLikeExperience() async throws {
        mockNetworkClient.mockResponse = BaseModel(meta: Meta(code: 200, errors: nil, exception: nil), data: 42)
        
        let result = try await sut.likeExperience(id: "test-123")
        XCTAssertEqual(result, 42)
        XCTAssertTrue(mockNetworkClient.lastEndpoint?.path.contains("test-123") ?? false)
    
        mockNetworkClient.mockResponse = BaseModel(meta: Meta(code: 200, errors: nil, exception: nil), data: 0)
        let zeroResult = try await sut.likeExperience(id: "test-123")
        XCTAssertEqual(zeroResult, 0)
    }
    
    private func createMockExperience(id: String, title: String) -> Experience {
        Experience(id: id, title: title, coverPhoto: "https://example.com/photo.jpg",
                   description: "Test description", viewsNumber: 100, likesNumber: 10,
                   recommended: 0, hasVideo: 0, detailedDescription: "Detailed description",
                   address: "Test address", reviewsNumber: 5, city: nil)
    }
}
