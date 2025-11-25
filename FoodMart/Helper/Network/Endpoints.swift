//
//  Endpoint.swift
//  FoodMart
//
//  Created by Prasha Maskey on 2025-11-22.
//

import Foundation

let baseURL = "https://7shifts.github.io/mobile-takehome/api/"

enum Endpoints {
    
    case category
    case foodItems
    
    func getURL() -> String {
        var endPoint = ""
        switch self {
        case .category:
            endPoint = "food_item_categories.json"
        case .foodItems:
            endPoint = "food_items.json"
        }
        return baseURL + endPoint
    }
}

