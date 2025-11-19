//
//  ExperienceRepositoryTests.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 19/11/2025.
//


import XCTest
import CoreData
@testable import Around_Egypt

final class ExperienceRepositoryTests: XCTestCase {
    
    var sut: ExperienceRepository!
    var mockExperienceService: MockExperienceService!
    var mockLocalDataSource: MockExperienceLocalDataSource!
    var mockConnectivityChecker: MockConnectivityChecker!
    var mockLikeStateManager: MockLikeStateManager!

    override func setUp() {
        super.setUp()
        mockExperienceService = MockExperienceService()
        mockLocalDataSource = MockExperienceLocalDataSource()
        mockConnectivityChecker = MockConnectivityChecker()
        mockLikeStateManager = MockLikeStateManager()
        
        sut = ExperienceRepository(
            experienceService: mockExperienceService,
            localDataSource: mockLocalDataSource,
            connectivityChecker: mockConnectivityChecker,
            likeStateManager: mockLikeStateManager
        )
    }
    
    override func tearDown() {
        sut = nil
        mockExperienceService = nil
        mockLocalDataSource = nil
        mockConnectivityChecker = nil
        mockLikeStateManager = nil
        super.tearDown()
    }
    
    func testFetchRecommendedExperiencesWhenOnlineSuccess() async throws {
        mockConnectivityChecker.isConnected = true
        let expectedExperiences = [createMockExperience(id: "1", title: "Online Exp")]
        mockExperienceService.recommendedExperiences = expectedExperiences
        
        let result = try await sut.fetchRecommendedExperiences()
        
        XCTAssertEqual(result.count, 1)
        XCTAssertEqual(result.first?.id, "1")
        XCTAssertTrue(mockLocalDataSource.saveExperiencesCalled)
        XCTAssertTrue(mockLocalDataSource.lastRecommendedFlag == true)
    }
    
    func testFetchRecommendedExperiencesWhenOnlineFailsFallbackToCache() async throws {
        mockConnectivityChecker.isConnected = true
        mockExperienceService.shouldThrowError = true
        let cachedExperiences = [createMockExperience(id: "2", title: "Cached Exp")]
        mockLocalDataSource.recommendedExperiences = cachedExperiences
        
        let result = try await sut.fetchRecommendedExperiences()
        
        XCTAssertEqual(result.count, 1)
        XCTAssertEqual(result.first?.id, "2")
        XCTAssertTrue(mockLocalDataSource.fetchRecommendedCalled)
    }
    
    func testFetchRecommendedExperiencesWhenOfflineUsesCache() async throws {
        mockConnectivityChecker.isConnected = false
        let cachedExperiences = [createMockExperience(id: "3", title: "Offline Exp")]
        mockLocalDataSource.recommendedExperiences = cachedExperiences
        
        let result = try await sut.fetchRecommendedExperiences()
        
        XCTAssertEqual(result.count, 1)
        XCTAssertEqual(result.first?.id, "3")
        XCTAssertFalse(mockExperienceService.fetchRecommendedCalled)
        XCTAssertTrue(mockLocalDataSource.fetchRecommendedCalled)
    }
    
    func testFetchRecentExperiencesWhenOnlineSuccess() async throws {
        mockConnectivityChecker.isConnected = true
        let expectedExperiences = [createMockExperience(id: "10", title: "Recent Online")]
        mockExperienceService.recentExperiences = expectedExperiences
        
        let result = try await sut.fetchRecentExperiences()
        
        XCTAssertEqual(result.count, 1)
        XCTAssertEqual(result.first?.id, "10")
        XCTAssertTrue(mockLocalDataSource.saveExperiencesCalled)
        XCTAssertTrue(mockLocalDataSource.lastRecommendedFlag == false)
    }
    
    func testFetchRecentExperiencesWhenOnlineFailsFallbackToCache() async throws {
        mockConnectivityChecker.isConnected = true
        mockExperienceService.shouldThrowError = true
        let cachedExperiences = [createMockExperience(id: "11", title: "Cached Recent")]
        mockLocalDataSource.recentExperiences = cachedExperiences
        
        let result = try await sut.fetchRecentExperiences()
        
        XCTAssertEqual(result.count, 1)
        XCTAssertEqual(result.first?.id, "11")
        XCTAssertTrue(mockLocalDataSource.fetchRecentCalled)
    }
    
    func testFetchRecentExperiencesWhenOfflineUsesCache() async throws {
        mockConnectivityChecker.isConnected = false
        let cachedExperiences = [createMockExperience(id: "12", title: "Offline Recent")]
        mockLocalDataSource.recentExperiences = cachedExperiences
        
        let result = try await sut.fetchRecentExperiences()
        
        XCTAssertEqual(result.count, 1)
        XCTAssertFalse(mockExperienceService.fetchRecentCalled)
        XCTAssertTrue(mockLocalDataSource.fetchRecentCalled)
    }
    
    func testFetchExperienceWhenOnlineSuccess() async throws {
        mockConnectivityChecker.isConnected = true
        let expectedExperience = createMockExperience(id: "20", title: "Detail Exp")
        mockExperienceService.experienceDetails = expectedExperience
        
        let result = try await sut.fetchExperience(id: "20")
        
        XCTAssertEqual(result.id, "20")
        XCTAssertTrue(mockLocalDataSource.saveExperienceCalled)
    }
    
    func testFetchExperienceWhenOnlineFailsFallbackToCache() async throws {
        mockConnectivityChecker.isConnected = true
        mockExperienceService.shouldThrowError = true
        let cachedExperience = createMockExperience(id: "21", title: "Cached Detail")
        mockLocalDataSource.cachedExperience = cachedExperience
        
        let result = try await sut.fetchExperience(id: "21")
        
        XCTAssertEqual(result.id, "21")
        XCTAssertTrue(mockLocalDataSource.getExperienceCalled)
    }
    
    func testFetchExperienceWhenOnlineFailsAndNoCacheThrowsError() async throws {
        mockConnectivityChecker.isConnected = true
        mockExperienceService.shouldThrowError = true
        mockLocalDataSource.cachedExperience = nil
        
        do {
            _ = try await sut.fetchExperience(id: "22")
            XCTFail("Should throw error")
        } catch {
            XCTAssertNotNil(error)
        }
    }
    
    func testFetchExperienceWhenOfflineUsesCache() async throws {
        mockConnectivityChecker.isConnected = false
        let cachedExperience = createMockExperience(id: "23", title: "Offline Detail")
        mockLocalDataSource.cachedExperience = cachedExperience
        
        let result = try await sut.fetchExperience(id: "23")
        
        XCTAssertEqual(result.id, "23")
        XCTAssertFalse(mockExperienceService.fetchDetailsCalled)
        XCTAssertTrue(mockLocalDataSource.getExperienceCalled)
    }
    
    func testSearchExperiencesWhenOnlineSuccess() async throws {
        mockConnectivityChecker.isConnected = true
        let expectedExperiences = [createMockExperience(id: "30", title: "Search Result")]
        mockExperienceService.searchResults = expectedExperiences
        
        let result = try await sut.searchExperiences(query: "test")
        
        XCTAssertEqual(result.count, 1)
        XCTAssertEqual(result.first?.id, "30")
        XCTAssertTrue(mockExperienceService.searchCalled)
    }
    
    func testLikeExperienceWhenOnlineSuccess() async throws {
        mockConnectivityChecker.isConnected = true
        mockExperienceService.numberOfLikes = 42

        let likesCount = try await sut.likeExperience(id: "60")

        XCTAssertEqual(likesCount, 42)
        XCTAssertTrue(mockLikeStateManager.markAsLikedCalled)
        XCTAssertTrue(mockExperienceService.likeCalled)
        XCTAssertTrue(mockLocalDataSource.updateLikeCalled)
    }
    
    private func createMockExperience(id: String, title: String) -> Experience {
        Experience(
            id: id,
            title: title,
            coverPhoto: "https://example.com/photo.jpg",
            description: "Test description",
            viewsNumber: 100,
            likesNumber: 10,
            recommended: 0,
            hasVideo: 0,
            detailedDescription: "Detailed description",
            address: "Test address",
            reviewsNumber: 5,
            city: nil
        )
    }
}
