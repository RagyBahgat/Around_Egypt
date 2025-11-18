//
//  ExperienceService.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 18/11/2025.
//

final class ExperienceService: ExperienceServiceProtocol {
    private let networkClient: NetworkClient
    
    init(networkClient: NetworkClient) {
        self.networkClient = networkClient
    }
    
    func fetchRecommendedExperiences() async throws -> [Experience] {
        var response: BaseModel<[Experience]>
        do {
            response = try await networkClient.request(
                endpoint: APIEndpoints.recommendedExperiences.endpoint
            )
        }catch {
            throw error
        }
        guard let experiences = response.data else {
            throw NetworkError.noData
        }
        return experiences
    }
    
    func fetchRecentExperiences() async throws -> [Experience] {
        var response: BaseModel<[Experience]>
        do {
            response = try await networkClient.request(
                endpoint: APIEndpoints.recentExperiences.endpoint
            )
        }catch {
            throw error
        }
        guard let experiences = response.data else {
            throw NetworkError.noData
        }
        return experiences
    }
    
    func fetchExperienceDetails(id: String) async throws -> Experience {
        var response: BaseModel<Experience>
        do {
            response = try await networkClient.request(
                endpoint: APIEndpoints.experienceDetails(id: id).endpoint
            )
        }catch {
            throw error
        }
        guard let experience = response.data else {
            throw NetworkError.noData
        }
        return experience
    }
    
    func searchExperiences(query: String) async throws -> [Experience] {
        var response: BaseModel<[Experience]>
        do {
            response = try await networkClient.request(
                endpoint: APIEndpoints.searchExperiences(query: query).endpoint
            )
        }catch {
            throw error
        }
        guard let experiences = response.data else {
            throw NetworkError.noData
        }
        return experiences
    }
}
