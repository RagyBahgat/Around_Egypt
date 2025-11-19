//
//  MockExperienceService.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 19/11/2025.
//

import Foundation
@testable import Around_Egypt

class MockExperienceService: ExperienceServiceProtocol {
    var recommendedExperiences: [Experience] = []
    var recentExperiences: [Experience] = []
    var experienceDetails: Experience?
    var searchResults: [Experience] = []
    var numberOfLikes: Int?
    
    var shouldThrowError = false
    var fetchRecommendedCalled = false
    var fetchRecentCalled = false
    var fetchDetailsCalled = false
    var searchCalled = false
    var likeCalled = false
    
    func fetchRecommendedExperiences() async throws -> [Experience] {
        fetchRecommendedCalled = true
        if shouldThrowError {
            throw NetworkError.invalidResponse
        }
        return recommendedExperiences
    }
    
    func fetchRecentExperiences() async throws -> [Experience] {
        fetchRecentCalled = true
        if shouldThrowError {
            throw NetworkError.invalidResponse
        }
        return recentExperiences
    }
    
    func fetchExperienceDetails(id: String) async throws -> Experience {
        fetchDetailsCalled = true
        if shouldThrowError {
            throw NetworkError.invalidResponse
        }
        guard let details = experienceDetails else {
            throw NetworkError.invalidResponse
        }
        return details
    }
    
    func searchExperiences(query: String) async throws -> [Experience] {
        searchCalled = true
        if shouldThrowError {
            throw NetworkError.invalidResponse
        }
        return searchResults
    }
    
    func likeExperience(id: String) async throws -> Int {
        likeCalled = true
        if shouldThrowError {
            throw NetworkError.invalidResponse
        }
        guard let likesCount = numberOfLikes else {
            throw NetworkError.noData
        }
        return likesCount
    }
}
