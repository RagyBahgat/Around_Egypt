//
//  HomeScreenViewModel.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 17/11/2025.
//

import Foundation

final class HomeScreenViewModel: ObservableObject {
    @Published var searchQuery: String = ""
    @Published var recommendedExperiences: [Experience] = []
    @Published var recentExperiences: [Experience] = []
    @Published var showErrorMessage: Bool = false
    @Published var errorMessage: String?
    @Published var showExperienceDetails = false
    @Published var selectedExperienceId: String?
    
    private let repository: ExperienceRepositoryProtocol
    
    // MARK: - Initialization
    init(repository: ExperienceRepositoryProtocol) {
        self.repository = repository
    }
    
    func fetchData() async {
        errorMessage = nil
        
        async let recommendedTask = fetchRecommendedExperiences()
        async let recentTask = fetchRecentExperiences()
        
        await recommendedTask
        await recentTask
        
        if recommendedExperiences.isEmpty || recentExperiences.isEmpty {
            errorMessage = "Failed to fetch recommended experiences"
            showErrorMessage = true
        }
    }
    
    private func fetchRecommendedExperiences() async {
        do {
            let experiences = try await repository.fetchRecommendedExperiences()
            self.recommendedExperiences = experiences
        } catch {
            self.errorMessage = "Failed to fetch recommended experiences: \(error.localizedDescription)"
            showErrorMessage = true
        }
    }
    
    private func fetchRecentExperiences() async {
        do {
            let experiences = try await repository.fetchRecentExperiences()
            self.recentExperiences = experiences
        } catch {
            self.errorMessage = "Failed to fetch recent experiences: \(error.localizedDescription)"
            showErrorMessage = true
        }
    }
    
    func showExperienceDetails(experienceId: String) {
        selectedExperienceId = experienceId
        showExperienceDetails = true
    }
}
