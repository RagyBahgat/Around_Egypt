//
//  ExperienceEntity+Extensions.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 18/11/2025.
//

import Foundation
import CoreData

extension ExperienceEntity {

    func toExperience() -> Experience {
        return Experience(
            id: self.id,
            title: self.title,
            coverPhoto: self.coverPhoto,
            description: self.experienceDescription,
            viewsNumber: Int(self.viewsNumber),
            likesNumber: Int(self.likesNumber),
            recommended: Int(self.recommended),
            hasVideo: Int(self.hasVideo),
            detailedDescription: self.detailedDescription,
            address: self.address,
            reviewsNumber: Int(self.reviewsNumber),
            city: self.city?.toCity(),
            isLiked: self.isLiked
        )
    }

    static func fromExperience(_ experience: Experience, isRecommended: Bool?, context: NSManagedObjectContext) -> ExperienceEntity {
        let entity = ExperienceEntity(context: context)
        entity.id = experience.id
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
        entity.isLiked = experience.isLiked
        
        entity.isRecommendedList = isRecommended ?? entity.isRecommendedList

        if let city = experience.city {
            entity.city = CityEntity.fromCity(city, context: context)
        }

        return entity
    }
}
