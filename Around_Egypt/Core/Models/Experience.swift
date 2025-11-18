//
//  Experience.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 18/11/2025.
//

struct Experience: Codable {
    var id, title: String?
    var coverPhoto: String?
    var description: String?
    var viewsNumber, likesNumber, recommended, hasVideo: Int?
    var detailedDescription, address: String?
    var reviewsNumber: Int?
    var city: City?
    var isLiked: Bool = false
    
    enum CodingKeys: String, CodingKey {
        case id, title
        case coverPhoto = "cover_photo"
        case description
        case viewsNumber = "views_no"
        case likesNumber = "likes_no"
        case recommended
        case hasVideo = "has_video"
        case detailedDescription = "detailed_description"
        case address
        case reviewsNumber = "reviews_no"
        case city
    }
    
    func withLikeState(_ isLiked: Bool) -> Experience {
        var experience = self
        experience.isLiked = isLiked
        return experience
    }
}
