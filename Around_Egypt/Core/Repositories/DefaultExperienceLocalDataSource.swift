//
//  DefaultExperienceLocalDataSource.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 18/11/2025.
//

import Foundation
import CoreData

final class DefaultExperienceLocalDataSource: ExperienceLocalDataSource {
    
    private let coreDataManager: CoreDataManagerProtocol
    
    init(coreDataManager: CoreDataManagerProtocol) {
        self.coreDataManager = coreDataManager
    }
    
    func saveExperience(_ experience: Experience) async throws {
        let context = coreDataManager.context
        
        try await context.perform {
            let fetchRequest: NSFetchRequest<ExperienceEntity> = ExperienceEntity.fetchRequest()
            fetchRequest.predicate = NSPredicate(format: "id == %@", experience.id ?? "")
            
            let existingExperiences = try context.fetch(fetchRequest)
            
            if existingExperiences.isEmpty {
                _ = ExperienceEntity.fromExperience(experience, isRecommended: nil, context: context)
            } else {
                for existingExperience in existingExperiences {
                    self.updateExperience(existingExperience, with: experience, isRecommended: nil, context: context)
                }
            }
            
            try context.save()
        }
    }
    
    func saveExperiences(_ experiences: [Experience], recommended: Bool) async throws {
        let context = coreDataManager.context
        
        try await context.perform {
            for experience in experiences {
                let fetchRequest: NSFetchRequest<ExperienceEntity> = ExperienceEntity.fetchRequest()
                let firstPredicate = NSPredicate(format: "id == %@", experience.id ?? "")
                let secondPredicate = NSPredicate(format: "isRecommendedList == %@", NSNumber(value: recommended))
                fetchRequest.predicate = NSCompoundPredicate(andPredicateWithSubpredicates: [firstPredicate, secondPredicate])
                
                if let existingExperience = try? context.fetch(fetchRequest).first {
                    self.updateExperience(existingExperience, with: experience, isRecommended: recommended, context: context)
                } else {
                    _ = ExperienceEntity.fromExperience(experience, isRecommended: recommended, context: context)
                }
            }
            
            try context.save()
        }
    }
    
    func fetchRecommendedExperiences() async throws -> [Experience] {
        let context = coreDataManager.context
        
        return try await context.perform {
            let fetchRequest: NSFetchRequest<ExperienceEntity> = ExperienceEntity.fetchRequest()
            fetchRequest.predicate = NSPredicate(format: "isRecommendedList == %@", NSNumber(value: true))
            let entities = try context.fetch(fetchRequest)
            return entities.map { $0.toExperience() }
        }
    }
    
    func fetchRecentExperiences() async throws -> [Experience] {
        let context = coreDataManager.context
        
        return try await context.perform {
            let fetchRequest: NSFetchRequest<ExperienceEntity> = ExperienceEntity.fetchRequest()
            fetchRequest.predicate = NSPredicate(format: "isRecommendedList == %@", NSNumber(value: false))
            let entities = try context.fetch(fetchRequest)
            return entities.map { $0.toExperience() }
        }
    }
    
    func getExperience(id: String) async throws -> Experience? {
        let context = coreDataManager.context
        
        return try await context.perform {
            let fetchRequest: NSFetchRequest<ExperienceEntity> = ExperienceEntity.fetchRequest()
            fetchRequest.predicate = NSPredicate(format: "id == %@", id)
            fetchRequest.fetchLimit = 1
            
            guard let entity = try context.fetch(fetchRequest).first else {
                return nil
            }
            
            return entity.toExperience()
        }
    }
    
    func updateLikeExperienceData(id: String, likesNumber: Int) async throws {
        let context = coreDataManager.context

        try await context.perform {
            let fetchRequest: NSFetchRequest<ExperienceEntity> = ExperienceEntity.fetchRequest()
            fetchRequest.predicate = NSPredicate(format: "id == %@", id)

            if let existingExperiences = try? context.fetch(fetchRequest) {
                for existingExperience in existingExperiences {
                    existingExperience.isLiked = true
                    existingExperience.likesNumber = Int64(likesNumber)
                }
            }

            try context.save()
        }
    }
    
    private func updateExperience(_ entity: ExperienceEntity, with experience: Experience, isRecommended: Bool?, context: NSManagedObjectContext) {
        entity.title = experience.title
        entity.coverPhoto = experience.coverPhoto
        entity.experienceDescription = experience.description
        entity.viewsNumber = Int64(experience.viewsNumber ?? 0)
        entity.likesNumber = Int64(experience.likesNumber ?? 0)
        entity.recommended = Int16(experience.recommended ?? 0)
        entity.hasVideo = Int16(experience.hasVideo ?? 0)
        entity.detailedDescription = experience.detailedDescription
        entity.address = experience.address
        entity.reviewsNumber = Int64(experience.reviewsNumber ?? 0)
        
        entity.isRecommendedList = isRecommended ?? entity.isRecommendedList
        
        if let city = experience.city {
            entity.city = CityEntity.fromCity(city, context: context)
        }
    }
}
