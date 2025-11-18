//
//  ExperienceServiceProtocol.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 18/11/2025.
//

protocol ExperienceServiceProtocol {
    func fetchRecommendedExperiences() async throws -> [Experience]
    func fetchRecentExperiences() async throws -> [Experience]
    func fetchExperienceDetails(id: String) async throws -> Experience
    func searchExperiences(query: String) async throws -> [Experience]
    func likeExperience(id: String) async throws -> Int
}
