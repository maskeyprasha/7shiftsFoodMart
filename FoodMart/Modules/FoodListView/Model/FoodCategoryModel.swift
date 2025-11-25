//
//  FoodCategoryModel.swift
//  FoodMart
//
//  Created by Prasha Maskey on 2025-11-22.
//

import Foundation

struct FoodCategory: Codable, Identifiable {
    let uuid: String
    let name: String
    
    var id: String {
        uuid
    }
}
