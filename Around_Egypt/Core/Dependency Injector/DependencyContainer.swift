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
    
    lazy var likeStateManager: LikeStateManagerProtocol = {
        return LikeStateManager()
    }()
    
    // MARK: - Services
    lazy var experienceService: ExperienceServiceProtocol = {
        return ExperienceService(networkClient: networkClient)
    }()
    
    // MARK: - Core Data
    lazy var localDataSource: ExperienceLocalDataSource = {
        return DefaultExperienceLocalDataSource(coreDataManager: CoreDataManager.shared)
    }()
    
    // MARK: - Connectivity
    lazy var connectivityChecker: ConnectivityCheckerProtocol = {
        return ConnectivityChecker()
    }()
    
    // MARK: - Repository
    lazy var experienceRepository: ExperienceRepositoryProtocol = {
        return ExperienceRepository(
            experienceService: experienceService,
            localDataSource: localDataSource,
            connectivityChecker: connectivityChecker,
            likeStateManager: likeStateManager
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
            repository: experienceRepository,
            likeStateManager: likeStateManager
        )
    }
    
    private init() {}
}
