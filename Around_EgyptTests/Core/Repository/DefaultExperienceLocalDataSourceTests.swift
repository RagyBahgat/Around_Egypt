//
//  DefaultExperienceLocalDataSourceTests.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 19/11/2025.
//

import XCTest
import CoreData
@testable import Around_Egypt

final class DefaultExperienceLocalDataSourceTests: XCTestCase {

    var sut: DefaultExperienceLocalDataSource!
    var mockCoreDataManager: MockCoreDataManager!

    override func setUp() {
        super.setUp()
        mockCoreDataManager = MockCoreDataManager()
        sut = DefaultExperienceLocalDataSource(coreDataManager: mockCoreDataManager)
    }

    override func tearDown() {
        let fetchRequest: NSFetchRequest<NSFetchRequestResult> = ExperienceEntity.fetchRequest()
        do {
            let results = try mockCoreDataManager.context.fetch(fetchRequest) as? [NSManagedObject] ?? []
            for object in results {
                mockCoreDataManager.context.delete(object)
            }
            try mockCoreDataManager.context.save()
        } catch {
            print("Failed to clean up: \(error)")
        }
        sut = nil
        mockCoreDataManager = nil
        super.tearDown()
    }
    
    func testSaveExperienceCreatesNewEntity() async throws {
        let experience = createMockExperience(id: "1", title: "Test Experience")
        
        try await sut.saveExperience(experience)
        let savedExperience = try await sut.getExperience(id: "1")
        
        XCTAssertNotNil(savedExperience)
        XCTAssertEqual(savedExperience?.id, "1")
        XCTAssertEqual(savedExperience?.title, "Test Experience")
    }

    func testSaveExperienceWithNilValues() async throws {
        let experience = Experience(
            id: "2",
            title: nil,
            coverPhoto: nil,
            description: nil,
            viewsNumber: nil,
            likesNumber: nil,
            recommended: nil,
            hasVideo: nil,
            detailedDescription: nil,
            address: nil,
            reviewsNumber: nil,
            city: nil
        )
        
        try await sut.saveExperience(experience)
        let savedExperience = try await sut.getExperience(id: "2")
        
        XCTAssertNotNil(savedExperience)
        XCTAssertEqual(savedExperience?.id, "2")
    }

    func testSaveExperienceWithCity() async throws {
        let city = City(id: 1, name: "Cairo", topPick: 1)
        
        let experience = createMockExperience(id: "3", title: "Cairo Experience", city: city)
        try await sut.saveExperience(experience)
        let savedExperience = try await sut.getExperience(id: "3")
        
        XCTAssertNotNil(savedExperience?.city)
        XCTAssertEqual(savedExperience?.city?.name, "Cairo")
    }

    func testSaveExperiencesAsRecommended() async throws {
        let experiences = [
            createMockExperience(id: "10", title: "Exp 1"),
            createMockExperience(id: "11", title: "Exp 2"),
            createMockExperience(id: "12", title: "Exp 3")
        ]
        
        try await sut.saveExperiences(experiences, recommended: true)
        let recommendedExperiences = try await sut.fetchRecommendedExperiences()
        
        XCTAssertEqual(recommendedExperiences.count, 3)
    }

    func testSaveExperiencesAsRecent() async throws {
        let experiences = [
            createMockExperience(id: "20", title: "Recent 1"),
            createMockExperience(id: "21", title: "Recent 2")
        ]
        
        try await sut.saveExperiences(experiences, recommended: false)
        let recentExperiences = try await sut.fetchRecentExperiences()
        
        XCTAssertEqual(recentExperiences.count, 2)
    }

    func testSaveExperiencesUpdatesExisting() async throws {
        let originalExperiences = [createMockExperience(id: "30", title: "Original")]
        
        try await sut.saveExperiences(originalExperiences, recommended: true)
        let updatedExperiences = [createMockExperience(id: "30", title: "Updated")]
        try await sut.saveExperiences(updatedExperiences, recommended: true)
        let savedExperience = try await sut.getExperience(id: "30")
        
        XCTAssertEqual(savedExperience?.title, "Updated")
    }

    func testGetExperienceReturnsCorrectExperience() async throws {
        let experience = createMockExperience(id: "40", title: "Find Me")
        
        try await sut.saveExperience(experience)
        let result = try await sut.getExperience(id: "40")
        
        XCTAssertNotNil(result)
        XCTAssertEqual(result?.id, "40")
        XCTAssertEqual(result?.title, "Find Me")
    }

    func testGetExperienceReturnsNilForNonExistent() async throws {
        let result = try await sut.getExperience(id: "non-existent")
        
        XCTAssertNil(result)
    }
    
    func testFetchRecommendedExperiencesReturnsOnlyRecommended() async throws {
        try await sut.saveExperiences([createMockExperience(id: "70", title: "Rec")], recommended: true)
        try await sut.saveExperiences([createMockExperience(id: "71", title: "Recent")], recommended: false)
        
        let result = try await sut.fetchRecommendedExperiences()
        
        XCTAssertEqual(result.count, 1)
        XCTAssertEqual(result.first?.id, "70")
    }

    func testFetchRecommendedExperiencesReturnsEmptyWhenNone() async throws {
        try await sut.saveExperiences([createMockExperience(id: "72", title: "Recent")], recommended: false)
        
        let result = try await sut.fetchRecommendedExperiences()
        
        XCTAssertEqual(result.count, 0)
    }

    func testFetchRecentExperiencesReturnsOnlyRecent() async throws {
        try await sut.saveExperiences([createMockExperience(id: "80", title: "Rec")], recommended: true)
        try await sut.saveExperiences([createMockExperience(id: "81", title: "Recent")], recommended: false)
        let result = try await sut.fetchRecentExperiences()
        
        XCTAssertEqual(result.count, 1)
        XCTAssertEqual(result.first?.id, "81")
    }

    func testFetchRecentExperiencesReturnsEmptyWhenNone() async throws {
        try await sut.saveExperiences([createMockExperience(id: "82", title: "Rec")], recommended: true)
        let result = try await sut.fetchRecentExperiences()
        
        XCTAssertEqual(result.count, 0)
    }
    
    func testUpdateLikeExperienceDataUpdatesLikesNumber() async throws {
        let experience = createMockExperience(id: "120", title: "Like Test", likesNumber: 10)
        
        try await sut.saveExperience(experience)
        try await sut.updateLikeExperienceData(id: "120", likesNumber: 25)
        let updatedExperience = try await sut.getExperience(id: "120")
        
        XCTAssertEqual(updatedExperience?.likesNumber, 25)
    }

    func testUpdateLikeExperienceDataWithZeroLikes() async throws {
        let experience = createMockExperience(id: "121", title: "Like Test", likesNumber: 10)
        
        try await sut.saveExperience(experience)
        try await sut.updateLikeExperienceData(id: "121", likesNumber: 0)
        let updatedExperience = try await sut.getExperience(id: "121")
        
        XCTAssertEqual(updatedExperience?.likesNumber, 0)
    }
    
    private func createMockExperience(
        id: String,
        title: String,
        city: City? = nil,
        likesNumber: Int = 0
    ) -> Experience {
        Experience(
            id: id,
            title: title,
            coverPhoto: "https://example.com/photo.jpg",
            description: "Test description",
            viewsNumber: 100,
            likesNumber: likesNumber,
            recommended: 0,
            hasVideo: 0,
            detailedDescription: "Detailed description",
            address: "Test address",
            reviewsNumber: 10,
            city: city
        )
    }
}
