//
//  MockLikeStateManager.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 19/11/2025.
//

import Foundation
@testable import Around_Egypt

class MockLikeStateManager: LikeStateManagerProtocol {
    private var likedIds: Set<String> = []
    
    var markAsLikedCalled = false
    var isLikedCalled = false
    
    func markAsLiked(id: String) {
        markAsLikedCalled = true
        likedIds.insert(id)
    }
    
    func isLiked(id: String) -> Bool {
        isLikedCalled = true
        return likedIds.contains(id)
    }
}
