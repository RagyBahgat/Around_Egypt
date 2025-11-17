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
        let response: BaseModel<[Experience]> = try await networkClient.request(
            endpoint: APIEndpoints.recommendedExperiences.endpoint
        )
        guard let experiences = response.data else {
            throw NetworkError.noData
        }
        return experiences
    }
    
    func fetchRecentExperiences() async throws -> [Experience] {
        let response: BaseModel<[Experience]> = try await networkClient.request(
            endpoint: APIEndpoints.recentExperiences.endpoint
        )
        guard let experiences = response.data else {
            throw NetworkError.noData
        }
        return experiences
    }
}
