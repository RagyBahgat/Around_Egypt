//
//  HomeScreenViewModel.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 17/11/2025.
//

import Foundation

@MainActor
final class HomeScreenViewModel: ObservableObject {
    @Published var recommendedExperiences: [Experience] = []
    @Published var recentExperiences: [Experience] = []
    @Published var showErrorMessage: Bool = false
    @Published var errorMessage: String?
    @Published var showExperienceDetails = false
    @Published var selectedExperienceId: String?
    @Published var searchQuery: String = ""
    @Published var isSearching: Bool = false
    @Published var searchResults: [Experience] = []
    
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
    
    func searchPressed() async {
        guard !searchQuery.isEmpty else {
            searchResults = []
            isSearching = false
            return
        }
        
        isSearching = true
        errorMessage = nil
        
        do {
            let experiences = try await repository.searchExperiences(query: searchQuery)
            self.searchResults = experiences
        } catch {
            self.errorMessage = "Search failed: \(error.localizedDescription)"
            showErrorMessage = true
        }
    }
    
    func likeExperience(experienceId: String) async {
        do {
            try await repository.likeExperience(id: experienceId)
        } catch {
            self.errorMessage = "Failed to like experience: \(error.localizedDescription)"
            showErrorMessage = true
        }
    }
}
