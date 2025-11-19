//
//  MockExperienceRepository.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 19/11/2025.
//

import Foundation
@testable import Around_Egypt

class MockExperienceRepository: ExperienceRepositoryProtocol {
    var experienceToReturn: Experience?
    var recommendedExperiences: [Experience] = []
    var recentExperiences: [Experience] = []
    var searchResults: [Experience] = []
    var likeResult: Int = 0
    
    var shouldThrowError = false
    var errorToThrow: Error = NetworkError.invalidResponse
    var shouldThrowRecommendedError = false
    var shouldThrowRecentError = false
    var shouldThrowSearchError = false
    var shouldThrowLikeError = false
    
    var fetchDelay: TimeInterval = 0
    
    var fetchExperienceCalled = false
    var fetchRecommendedCalled = false
    var fetchRecentCalled = false
    var searchCalled = false
    var likeCalled = false
    var lastFetchedId: String?
    var lastSearchQuery: String?
    var lastLikedId: String?
        
    func fetchExperience(id: String) async throws -> Experience {
        fetchExperienceCalled = true
        lastFetchedId = id
        
        if fetchDelay > 0 {
            try await Task.sleep(nanoseconds: UInt64(fetchDelay * 1_000_000_000))
        }
        
        if shouldThrowError {
            throw errorToThrow
        }
        
        guard let experience = experienceToReturn else {
            throw NetworkError.invalidResponse
        }
        
        return experience
    }
    
    func fetchRecommendedExperiences() async throws -> [Experience] {
        fetchRecommendedCalled = true
        if fetchDelay > 0 {
            try await Task.sleep(nanoseconds: UInt64(fetchDelay * 1_000_000_000))
        }
        if shouldThrowRecommendedError {
            throw NetworkError.invalidResponse
        }
        return recommendedExperiences
    }
    
    func fetchRecentExperiences() async throws -> [Experience] {
        fetchRecentCalled = true
        if fetchDelay > 0 {
            try await Task.sleep(nanoseconds: UInt64(fetchDelay * 1_000_000_000))
        }
        if shouldThrowRecentError {
            throw NetworkError.invalidResponse
        }
        return recentExperiences
    }
    
    func searchExperiences(query: String) async throws -> [Experience] {
        searchCalled = true
        lastSearchQuery = query
        if shouldThrowSearchError {
            throw NetworkError.invalidResponse
        }
        return searchResults
    }
    
    func likeExperience(id: String) async throws -> Int {
        likeCalled = true
        lastLikedId = id
        if shouldThrowLikeError {
            throw NetworkError.invalidResponse
        }
        return likeResult
    }
}
