//
//  FoodItemModel.swift
//  FoodMart
//
//  Created by Prasha Maskey on 2025-11-22.
//

import Foundation

struct FoodItem: Codable, Identifiable {
    let uuid: String
    let name: String
    let price: Double
    let categoryUUID: String
    let imageURL: String
    
    var id: String {
        uuid
    }
    
    enum CodingKeys: String, CodingKey {
        case uuid
        case name
        case price
        case categoryUUID = "category_uuid"
        case imageURL = "image_url"
    }
    
}
