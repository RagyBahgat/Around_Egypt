//
//  APIEndpoints.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 17/11/2025.
//

import Foundation

enum APIEndpoints {
    case recommendedExperiences
    case recentExperiences
    case experienceDetails(id: String)
    case searchExperiences(query: String)
    case likeExperience(id: String)
    
    var endpoint: Endpoint {
        switch self {
        case .recommendedExperiences:
            return Endpoint(
                path: "/api/v2/experiences",
                method: .get,
                queryItems: ["filter[recommended]": "true"]
            )
            
        case .recentExperiences:
            return Endpoint(
                path: "/api/v2/experiences",
                method: .get
            )
            
        case .experienceDetails(let id):
            return Endpoint(
                path: "/api/v2/experiences/\(id)",
                method: .get
            )
            
        case .searchExperiences(let query):
            return Endpoint(
                path: "/api/v2/experiences",
                method: .get,
                queryItems: ["filter[title]": query]
            )
            
        case .likeExperience(let id):
            return Endpoint(
                path: "/api/v2/experiences/\(id)/like",
                method: .post
            )
        }
    }
}
