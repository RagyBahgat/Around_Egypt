//
//  CityEntity+Extensions.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 18/11/2025.
//

import Foundation
import CoreData

extension CityEntity {

    func toCity() -> City {
        return City(
            id: Int(self.id),
            name: self.name ?? "",
            topPick: 0
        )
    }

    static func fromCity(_ city: City, context: NSManagedObjectContext) -> CityEntity {
        let fetchRequest: NSFetchRequest<CityEntity> = CityEntity.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "id == %@", "\(city.id)")

        if let existingCity = try? context.fetch(fetchRequest).first {
            return existingCity
        }

        let entity = CityEntity(context: context)
        entity.id = Int64(city.id)
        entity.name = city.name
        return entity
    }
}
