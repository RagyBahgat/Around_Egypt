//
//  City.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 18/11/2025.
//

import Foundation

struct City: Codable {
    let id: Int
    let name: String
    let topPick: Int
    
    enum CodingKeys: String, CodingKey {
        case id, name
        case topPick = "top_pick"
    }
}
