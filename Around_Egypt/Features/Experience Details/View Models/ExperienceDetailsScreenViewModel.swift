//
//  ExperienceDetailsScreenViewModel.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 18/11/2025.
//


import Foundation

@MainActor
final class ExperienceScreenViewModel: ObservableObject {
    @Published var experience: Experience?
    @Published var showErrorMessage: Bool = false
    @Published var errorMessage: String?
    
    private let repository: ExperienceRepositoryProtocol
    private let likeStateManager: LikeStateManagerProtocol
    private let experienceId: String
    
    init(
        experienceId: String,
        repository: ExperienceRepositoryProtocol,
        likeStateManager: LikeStateManagerProtocol
    ) {
        self.experienceId = experienceId
        self.repository = repository
        self.likeStateManager = likeStateManager
    }
    
    func fetchExperience() async {
        errorMessage = nil
        
        do {
            let fetchedExperience = try await repository.fetchExperience(id: experienceId)
            self.experience = fetchedExperience
        } catch {
            self.errorMessage = "Failed to fetch experience: \(error.localizedDescription)"
            showErrorMessage = true
        }
    }
    
    func likeExperience() async {
        do {
            experience?.likesNumber = try await repository.likeExperience(id: experienceId)
            experience?.isLiked = true
        } catch {
            errorMessage = error.localizedDescription
            showErrorMessage = true
        }
    }
}
