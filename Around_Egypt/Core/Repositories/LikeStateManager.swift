//
//  LikeStateManager.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 18/11/2025.
//

import Foundation

final class LikeStateManager: LikeStateManagerProtocol {
    private let userDefaults = UserDefaults.standard
    private let likedExperiencesKey = "likedExperiences"
    
    private var likedIds: Set<String> {
        get {
            let array = userDefaults.stringArray(forKey: likedExperiencesKey) ?? []
            return Set(array)
        }
        set {
            userDefaults.set(Array(newValue), forKey: likedExperiencesKey)
        }
    }
    
    func markAsLiked(id: String) {
        var ids = likedIds
        ids.insert(id)
        likedIds = ids
    }
    
    func isLiked(id: String) -> Bool {
        likedIds.contains(id)
    }
}
