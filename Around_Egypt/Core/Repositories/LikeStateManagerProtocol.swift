//
//  LikeStateManagerProtocol.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 18/11/2025.
//

protocol LikeStateManagerProtocol {
    func markAsLiked(id: String)
    func isLiked(id: String) -> Bool
}
