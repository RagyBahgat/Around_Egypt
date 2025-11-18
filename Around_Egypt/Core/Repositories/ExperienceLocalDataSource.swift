//
//  ExperienceLocalDataSource.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 18/11/2025.
//

import Foundation

protocol ExperienceLocalDataSource {
    func saveExperience(_ experience: Experience) async throws
    func saveExperiences(_ experiences: [Experience], recommended: Bool) async throws
    func fetchRecommendedExperiences() async throws -> [Experience]
    func fetchRecentExperiences() async throws -> [Experience]
    func getExperience(id: String) async throws -> Experience?
    func updateLikeExperienceData(id: String, likesNumber: Int) async throws 
}
