//
//  DependencyContainer.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 18/11/2025.
//

import Foundation

final class DependencyContainer {
    static let shared = DependencyContainer()
    
    // MARK: - Network Layer
    lazy var networkConfiguration: NetworkConfiguration = {
        return .default
    }()
    
    lazy var networkClient: NetworkClient = {
        return DefaultNetworkClient(configuration: networkConfiguration)
    }()
    
    // MARK: - Services
    lazy var experienceService: ExperienceServiceProtocol = {
        return ExperienceService(networkClient: networkClient)
    }()
    
    // MARK: - Repository
    lazy var experienceRepository: ExperienceRepositoryProtocol = {
        return ExperienceRepository(
            experienceService: experienceService
        )
    }()
    
    @MainActor func makeHomeViewModel() -> HomeScreenViewModel {
        HomeScreenViewModel(
            repository: experienceRepository
        )
    }
    
    @MainActor func makeExperienceScreenViewModel(experienceId: String) -> ExperienceScreenViewModel {
        ExperienceScreenViewModel(
            experienceId: experienceId,
            repository: experienceRepository
        )
    }
    
    private init() {}
}
