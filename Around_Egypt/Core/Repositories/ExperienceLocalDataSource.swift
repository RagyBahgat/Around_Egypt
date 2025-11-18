//
//  ExperienceLocalDataSource.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 18/11/2025.
//

import Foundation

protocol ExperienceLocalDataSource {
    func fetchRecommendedExperiences() async throws -> [Experience]
    func fetchRecentExperiences() async throws -> [Experience]
    func getExperience(id: String) async throws -> Experience?
}
