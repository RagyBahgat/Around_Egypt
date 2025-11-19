//
//  MockExperienceLocalDataSource.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 19/11/2025.
//

import Foundation
@testable import Around_Egypt

class MockExperienceLocalDataSource: ExperienceLocalDataSource {
    var recommendedExperiences: [Experience] = []
    var recentExperiences: [Experience] = []
    var allExperiences: [Experience] = []
    var cachedExperience: Experience?
    
    var saveExperienceCalled = false
    var saveExperiencesCalled = false
    var getExperienceCalled = false
    var getAllExperiencesCalled = false
    var fetchRecommendedCalled = false
    var fetchRecentCalled = false
    var deleteExperienceCalled = false
    var clearAllCalled = false
    var updateLikeCalled = false
    
    var lastRecommendedFlag: Bool?
    var lastDeletedId: String?
    
    func saveExperience(_ experience: Experience) async throws {
        saveExperienceCalled = true
    }
    
    func saveExperiences(_ experiences: [Experience], recommended: Bool) async throws {
        saveExperiencesCalled = true
        lastRecommendedFlag = recommended
    }
    
    func getExperience(id: String) async throws -> Experience? {
        getExperienceCalled = true
        return cachedExperience
    }
    
    func getAllExperiences() async throws -> [Experience] {
        getAllExperiencesCalled = true
        return allExperiences
    }
    
    func fetchRecommendedExperiences() async throws -> [Experience] {
        fetchRecommendedCalled = true
        return recommendedExperiences
    }
    
    func fetchRecentExperiences() async throws -> [Experience] {
        fetchRecentCalled = true
        return recentExperiences
    }
    
    func deleteExperience(id: String) async throws {
        deleteExperienceCalled = true
        lastDeletedId = id
    }
    
    func clearAllExperiences() async throws {
        clearAllCalled = true
    }
    
    func updateLikeExperienceData(id: String, likesNumber: Int) async throws {
        updateLikeCalled = true
    }
}
