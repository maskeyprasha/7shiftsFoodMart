//
//  FoodMartServices.swift
//  FoodMart
//
//  Created by Prasha Maskey on 2025-11-24.
//

import Foundation

protocol FoodServices {
    func getFoodItems() async throws -> [FoodItem]
    func getCategories() async throws -> [FoodCategory]
}

extension NetworkManager: FoodServices {
    func getFoodItems() async throws -> [FoodItem] {
        try await fetchData(from: .foodItems)
    }
    
    func getCategories() async throws -> [FoodCategory] {
        try await fetchData(from: .category)
    }
    
    
}
