//
//  ExperienceRepository.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 18/11/2025.
//

final class ExperienceRepository: ExperienceRepositoryProtocol {
    private let experienceService: ExperienceServiceProtocol
    private let localDataSource: ExperienceLocalDataSource
    private let connectivityChecker: ConnectivityCheckerProtocol
    
    init(
        experienceService: ExperienceServiceProtocol,
        localDataSource: ExperienceLocalDataSource,
        connectivityChecker: ConnectivityCheckerProtocol
    ) {
        self.experienceService = experienceService
        self.localDataSource = localDataSource
        self.connectivityChecker = connectivityChecker
        self.connectivityChecker.startMonitoring()
    }
    
    func fetchRecommendedExperiences() async throws -> [Experience] {
        if connectivityChecker.isConnected {
            do {
                let experiences = try await experienceService.fetchRecommendedExperiences()
                try await localDataSource.saveExperiences(experiences, recommended: true)
                return experiences
            } catch {
                return try await localDataSource.fetchRecommendedExperiences()
            }
        } else {
            return try await localDataSource.fetchRecommendedExperiences()
        }
    }

    func fetchRecentExperiences() async throws -> [Experience] {
        if connectivityChecker.isConnected {
            do {
                let experiences = try await experienceService.fetchRecentExperiences()
                try await localDataSource.saveExperiences(experiences, recommended: false)
                return experiences
            } catch {
                return try await localDataSource.fetchRecentExperiences()
            }
        } else {
            return try await localDataSource.fetchRecentExperiences()
        }
    }

    // MARK: - New Methods

    func fetchExperience(id: String) async throws -> Experience {
        if connectivityChecker.isConnected {
            do {
                let experience = try await experienceService.fetchExperienceDetails(id: id)
                try await localDataSource.saveExperience(experience)
                return experience
            } catch {
                if let cachedExperience = try await localDataSource.getExperience(id: id) {
                    return cachedExperience
                }
                throw error
            }
        } else {
            if let cachedExperience = try await localDataSource.getExperience(id: id) {
                return cachedExperience
            }
            throw NetworkError.noInternetConnection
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
