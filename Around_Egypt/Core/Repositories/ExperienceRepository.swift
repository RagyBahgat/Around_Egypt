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
                    return experiences
                } catch {
                    throw error
                }
            } else {
                let experiences = try await localDataSource.fetchRecommendedExperiences()
                return experiences
            }
        }
    
    func fetchRecentExperiences() async throws -> [Experience] {
        if connectivityChecker.isConnected {
            do {
                let experiences = try await experienceService.fetchRecentExperiences()
                return experiences
            } catch {
                throw error
            }
        } else {
            let experiences = try await localDataSource.fetchRecentExperiences()
            return experiences
        }
    }
    
    func fetchExperience(id: String) async throws -> Experience {
        if connectivityChecker.isConnected {
            do {
                let experience = try await experienceService.fetchExperienceDetails(id: id)
                return experience
            } catch {
                throw error
            }
        } else {
            if let experience = try await localDataSource.getExperience(id: id) {
                return experience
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
