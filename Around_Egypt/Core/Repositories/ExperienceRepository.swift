//
//  ExperienceRepository.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 18/11/2025.
//

final class ExperienceRepository: ExperienceRepositoryProtocol {
    private let experienceService: ExperienceServiceProtocol
    
    init(
        experienceService: ExperienceServiceProtocol
    ) {
        self.experienceService = experienceService
    }
    
    func fetchRecommendedExperiences() async throws -> [Experience] {
        do {
            let experiences = try await experienceService.fetchRecommendedExperiences()
            return experiences
        } catch {
            throw error
        }
    }
    
    func fetchRecentExperiences() async throws -> [Experience] {
        do {
            let experiences = try await experienceService.fetchRecentExperiences()
            return experiences
        } catch {
            throw error
        }
    }
    
    func fetchExperience(id: String) async throws -> Experience {
        do {
            let experience = try await experienceService.fetchExperienceDetails(id: id)
            return experience
        } catch {
            throw error
        }
    }
    
    func searchExperiences(query: String) async throws -> [Experience] {
        do {
            let experiences = try await experienceService.searchExperiences(query: query)
            return experiences
        } catch {
            throw error
        }
    }
}
