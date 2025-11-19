//
//  ExperienceScreenViewModelTests.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 19/11/2025.
//

import XCTest
@testable import Around_Egypt

@MainActor
final class ExperienceScreenViewModelTests: XCTestCase {

    var sut: ExperienceScreenViewModel!
    var mockRepository: MockExperienceRepository!
    var mockLikeStateManager: MockLikeStateManager!
    let testExperienceId = "test-123"

    override func setUp() {
        super.setUp()
        mockRepository = MockExperienceRepository()
        mockLikeStateManager = MockLikeStateManager()
        sut = ExperienceScreenViewModel(
            experienceId: testExperienceId,
            repository: mockRepository,
            likeStateManager: mockLikeStateManager
        )
    }

    override func tearDown() {
        sut = nil
        mockRepository = nil
        mockLikeStateManager = nil
        super.tearDown()
    }

    func testInitialState() {
        XCTAssertNil(sut.experience)
        XCTAssertNil(sut.errorMessage)
    }


    func testFetchExperienceSuccess() async {
        let expectedExperience = createMockExperience(id: testExperienceId, title: "Test Experience")
        mockRepository.experienceToReturn = expectedExperience

        await sut.fetchExperience()

        XCTAssertNotNil(sut.experience)
        XCTAssertEqual(sut.experience?.id, testExperienceId)
        XCTAssertEqual(sut.experience?.title, "Test Experience")
        XCTAssertNil(sut.errorMessage)
        XCTAssertTrue(mockRepository.fetchExperienceCalled)
        XCTAssertEqual(mockRepository.lastFetchedId, testExperienceId)
    }

    func testFetchExperienceFailure() async {
        mockRepository.shouldThrowError = true
        mockRepository.errorToThrow = NetworkError.invalidResponse

        await sut.fetchExperience()

        XCTAssertNil(sut.experience)
        XCTAssertNotNil(sut.errorMessage)
        XCTAssertTrue(sut.errorMessage?.contains("Failed to fetch experience") ?? false)
        XCTAssertTrue(mockRepository.fetchExperienceCalled)
    }

    func testFetchExperienceNoInternetConnection() async {
        mockRepository.shouldThrowError = true
        mockRepository.errorToThrow = NetworkError.noInternetConnection

        await sut.fetchExperience()
        
        XCTAssertNil(sut.experience)
        XCTAssertNotNil(sut.errorMessage)
        XCTAssertTrue(sut.errorMessage?.contains("No internet connection") ?? false)
    }

    func testFetchExperienceClearsErrorOnSuccess() async {
        mockRepository.shouldThrowError = true
        mockRepository.errorToThrow = NetworkError.invalidResponse
        await sut.fetchExperience()
        XCTAssertNotNil(sut.errorMessage)

        mockRepository.shouldThrowError = false
        let expectedExperience = createMockExperience(id: testExperienceId, title: "Success")
        mockRepository.experienceToReturn = expectedExperience
        await sut.fetchExperience()

        XCTAssertNil(sut.errorMessage)
        XCTAssertNotNil(sut.experience)
    }

    func testMultipleFetchCallsHandledCorrectly() async {
        let experience1 = createMockExperience(id: testExperienceId, title: "First")
        let experience2 = createMockExperience(id: testExperienceId, title: "Second")

        mockRepository.experienceToReturn = experience1
        await sut.fetchExperience()
        XCTAssertEqual(sut.experience?.title, "First")

        mockRepository.experienceToReturn = experience2
        await sut.fetchExperience()

        XCTAssertEqual(sut.experience?.title, "Second")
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
