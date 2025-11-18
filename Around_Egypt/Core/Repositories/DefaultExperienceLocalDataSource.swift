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
}
