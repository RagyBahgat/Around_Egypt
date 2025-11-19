//
//  ExperienceRepository.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 18/11/2025.
//

import Foundation

final class ExperienceRepository: ExperienceRepositoryProtocol {
    private let experienceService: ExperienceServiceProtocol
    private let localDataSource: ExperienceLocalDataSource
    private let connectivityChecker: ConnectivityCheckerProtocol
    private let likeStateManager: LikeStateManagerProtocol
    
    init(
        experienceService: ExperienceServiceProtocol,
        localDataSource: ExperienceLocalDataSource,
        connectivityChecker: ConnectivityCheckerProtocol,
        likeStateManager: LikeStateManagerProtocol
    ) {
        self.experienceService = experienceService
        self.localDataSource = localDataSource
        self.connectivityChecker = connectivityChecker
        self.likeStateManager = likeStateManager
        self.connectivityChecker.startMonitoring()
    }
    
    private func enrichWithLikeState(_ experiences: [Experience]) -> [Experience] {
            experiences.map { experience in
                experience.withLikeState(likeStateManager.isLiked(id: experience.id ?? ""))
            }
        }

    func fetchRecommendedExperiences() async throws -> [Experience] {
            if connectivityChecker.isConnected {
                do {
                    let experiences = try await experienceService.fetchRecommendedExperiences()
                    let enriched = enrichWithLikeState(experiences)
                    try await localDataSource.saveExperiences(enriched, recommended: true)
                    return enriched
                } catch {
                    do{
                        let cached = try await localDataSource.fetchRecommendedExperiences()
                        return enrichWithLikeState(cached)
                    }catch {
                        throw error
                    }
                }
            } else {
                do{
                    let cached = try await localDataSource.fetchRecommendedExperiences()
                    return enrichWithLikeState(cached)
                }catch {
                    throw error
                }
            }
        }
        
        func fetchRecentExperiences() async throws -> [Experience] {
            if connectivityChecker.isConnected {
                do {
                    let experiences = try await experienceService.fetchRecentExperiences()
                    let enriched = enrichWithLikeState(experiences)
                    try await localDataSource.saveExperiences(enriched, recommended: false)
                    return enriched
                } catch {
                    do{
                        let cached = try await localDataSource.fetchRecentExperiences()
                        return enrichWithLikeState(cached)
                    }catch {
                        throw error
                    }
                }
            } else {
                do{
                    let cached = try await localDataSource.fetchRecentExperiences()
                    return enrichWithLikeState(cached)
                }catch {
                    throw error
                }
            }
        }
        
        func fetchExperience(id: String) async throws -> Experience {
            if connectivityChecker.isConnected {
                do {
                    let experience = try await experienceService.fetchExperienceDetails(id: id)
                    let enriched = experience.withLikeState(likeStateManager.isLiked(id: id))
                    try await localDataSource.saveExperience(enriched)
                    return enriched
                } catch {
                    if let cachedExperience = try await localDataSource.getExperience(id: id) {
                        return cachedExperience.withLikeState(likeStateManager.isLiked(id: id))
                    }
                    throw error
                }
            } else {
                if let cachedExperience = try await localDataSource.getExperience(id: id) {
                    return cachedExperience.withLikeState(likeStateManager.isLiked(id: id))
                }
                throw NetworkError.noInternetConnection
            }
        }
    
    func likeExperience(id: String) async throws -> Int {
        likeStateManager.markAsLiked(id: id)

        if connectivityChecker.isConnected {
            do {
                let numberOfLikes = try await experienceService.likeExperience(id: id)
                try await localDataSource.updateLikeExperienceData(
                    id: id,
                    likesNumber: numberOfLikes
                )
                
                NotificationCenter.default.post(
                    name: .experienceLikeStateChanged,
                    object: nil,
                    userInfo: ["id": id, "numberOfLikes": numberOfLikes]
                )
                
                return numberOfLikes
            } catch {
                throw error
            }
        } else {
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
