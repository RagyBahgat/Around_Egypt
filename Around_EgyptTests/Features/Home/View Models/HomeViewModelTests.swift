//
//  HomeViewModelTests.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 19/11/2025.
//

import XCTest
@testable import Around_Egypt

@MainActor
final class HomeViewModelTests: XCTestCase {

    var sut: HomeScreenViewModel!
    var mockRepository: MockExperienceRepository!

    override func setUp() {
        super.setUp()
        mockRepository = MockExperienceRepository()
        sut = HomeScreenViewModel(repository: mockRepository)
    }

    override func tearDown() {
        sut = nil
        mockRepository = nil
        super.tearDown()
    }
    
    func testInitialState() {
        XCTAssertTrue(sut.recommendedExperiences.isEmpty)
        XCTAssertTrue(sut.recentExperiences.isEmpty)
        XCTAssertNil(sut.errorMessage)
        XCTAssertFalse(sut.showExperienceDetails)
        XCTAssertNil(sut.selectedExperienceId)
        XCTAssertEqual(sut.searchQuery, "")
        XCTAssertFalse(sut.isSearching)
        XCTAssertTrue(sut.searchResults.isEmpty)
    }

    func testFetchDataSuccess() async {
        let recommended = [createMockExperience(id: "1", title: "Recommended")]
        let recent = [createMockExperience(id: "2", title: "Recent")]
        mockRepository.recommendedExperiences = recommended
        mockRepository.recentExperiences = recent

        await sut.fetchData()

        XCTAssertEqual(sut.recommendedExperiences.count, 1)
        XCTAssertEqual(sut.recommendedExperiences.first?.id, "1")
        XCTAssertEqual(sut.recentExperiences.count, 1)
        XCTAssertEqual(sut.recentExperiences.first?.id, "2")
        XCTAssertNil(sut.errorMessage)
        XCTAssertTrue(mockRepository.fetchRecommendedCalled)
        XCTAssertTrue(mockRepository.fetchRecentCalled)
    }

    func testFetchDataRecommendedFailure() async {
        mockRepository.shouldThrowRecommendedError = true
        mockRepository.recentExperiences = [createMockExperience(id: "2", title: "Recent")]

        await sut.fetchData()

        XCTAssertTrue(sut.recommendedExperiences.isEmpty)
        XCTAssertEqual(sut.recentExperiences.count, 1)
        XCTAssertNotNil(sut.errorMessage)
    }

    func testFetchDataRecentFailure() async {
        mockRepository.recommendedExperiences = [createMockExperience(id: "1", title: "Recommended")]
        mockRepository.shouldThrowRecentError = true
        
        await sut.fetchData()

        XCTAssertEqual(sut.recommendedExperiences.count, 1)
        XCTAssertTrue(sut.recentExperiences.isEmpty)
        XCTAssertNotNil(sut.errorMessage)
    }

    func testFetchDataBothFailure() async {
        mockRepository.shouldThrowRecommendedError = true
        mockRepository.shouldThrowRecentError = true

        await sut.fetchData()

        XCTAssertTrue(sut.recommendedExperiences.isEmpty)
        XCTAssertTrue(sut.recentExperiences.isEmpty)
        XCTAssertNotNil(sut.errorMessage)
    }

    func testShowExperienceDetails() {
        sut.showExperienceDetails(experienceId: "test-123")

        XCTAssertTrue(sut.showExperienceDetails)
        XCTAssertEqual(sut.selectedExperienceId, "test-123")
    }

    func testShowExperienceDetailsMultipleCalls() {
        sut.showExperienceDetails(experienceId: "first-id")
        XCTAssertEqual(sut.selectedExperienceId, "first-id")

        sut.showExperienceDetails(experienceId: "second-id")

        XCTAssertEqual(sut.selectedExperienceId, "second-id")
        XCTAssertTrue(sut.showExperienceDetails)
    }
    
    func testSearchPressedSuccess() async {
        sut.searchQuery = "pyramid"
        let searchResults = [
            createMockExperience(id: "10", title: "Great Pyramid"),
            createMockExperience(id: "11", title: "Pyramid of Giza")
        ]
        mockRepository.searchResults = searchResults

        await sut.searchPressed()

        XCTAssertEqual(sut.searchResults.count, 2)
        XCTAssertTrue(sut.searchResults.contains(where: { $0.id == "10" }))
        XCTAssertNil(sut.errorMessage)
        XCTAssertTrue(sut.isSearching)
        XCTAssertTrue(mockRepository.searchCalled)
        XCTAssertEqual(mockRepository.lastSearchQuery, "pyramid")
    }

    func testSearchPressedWithEmptyQuery() async {
        sut.searchQuery = ""
        sut.searchResults = [createMockExperience(id: "1", title: "Old Result")]
        sut.isSearching = true

        await sut.searchPressed()

        XCTAssertTrue(sut.searchResults.isEmpty)
        XCTAssertFalse(sut.isSearching)
        XCTAssertFalse(mockRepository.searchCalled)
    }

    func testSearchPressedFailure() async {
        sut.searchQuery = "test"
        mockRepository.shouldThrowSearchError = true

        await sut.searchPressed()

        XCTAssertNotNil(sut.errorMessage)
        XCTAssertTrue(sut.errorMessage?.contains("Search failed") ?? false)
        XCTAssertTrue(sut.isSearching)
    }

    func testSearchPressedClearsErrorOnSuccess() async {
        sut.searchQuery = "test"
        mockRepository.shouldThrowSearchError = true
        await sut.searchPressed()
        XCTAssertNotNil(sut.errorMessage)

        mockRepository.shouldThrowSearchError = false
        mockRepository.searchResults = [createMockExperience(id: "1", title: "Result")]
        await sut.searchPressed()

        XCTAssertNil(sut.errorMessage)
    }

    func testSearchPressedWithWhitespaceQuery() async {
        sut.searchQuery = "   "
        sut.searchResults = [createMockExperience(id: "1", title: "Old")]

        await sut.searchPressed()

        XCTAssertTrue(mockRepository.searchCalled || sut.searchResults.isEmpty)
    }

    func testCompleteUserFlowSuccess() async {
        let recommended = [createMockExperience(id: "1", title: "Recommended")]
        let recent = [createMockExperience(id: "2", title: "Recent")]
        mockRepository.recommendedExperiences = recommended
        mockRepository.recentExperiences = recent
        mockRepository.searchResults = [createMockExperience(id: "3", title: "Search")]

        await sut.fetchData()
        XCTAssertEqual(sut.recommendedExperiences.count, 1)
        XCTAssertEqual(sut.recentExperiences.count, 1)

        sut.showExperienceDetails(experienceId: "1")
        XCTAssertTrue(sut.showExperienceDetails)

        sut.searchQuery = "test"
        await sut.searchPressed()
        XCTAssertEqual(sut.searchResults.count, 1)

        await sut.likeExperience(experienceId: "1")
        XCTAssertNil(sut.errorMessage)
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
