//
//  MockCoreDataManager.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 19/11/2025.
//

import Foundation
import CoreData
@testable import Around_Egypt

class MockCoreDataManager: CoreDataManagerProtocol {
    let persistentContainer: NSPersistentContainer
    var context: NSManagedObjectContext {
        persistentContainer.viewContext
    }

    init() {
        guard let modelURL = Bundle.main.url(forResource: "AroundEgyptDataModel", withExtension: "momd"),
              let model = NSManagedObjectModel(contentsOf: modelURL) else {
            fatalError("Failed to load Core Data model")
        }
        persistentContainer = NSPersistentContainer(name: "AroundEgyptDataModel", managedObjectModel: model)
        let description = NSPersistentStoreDescription()
        description.type = NSInMemoryStoreType
        persistentContainer.persistentStoreDescriptions = [description]
        persistentContainer.loadPersistentStores { _, error in
            if let error = error {
                fatalError("Failed to load in-memory store: \(error)")
            }
        }
    }
}
