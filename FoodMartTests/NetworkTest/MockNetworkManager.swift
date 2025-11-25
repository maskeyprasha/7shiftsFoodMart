//
//  MockNetworkManager.swift
//  FoodMartTests
//
//  Created by Prasha Maskey on 2025-11-23.
//

import XCTest
@testable import FoodMart

final class MockNetworkManager: NetworkManagerProtocol, Mockable {
    
    // var fileToLoad: String = "FoodItems"
    var fileToLoad: String = "FoodItems"
    var categoriesFileToLoad: String = "FoodCategory"
    var failFoodItemsAPIs: Bool = false
    var failCategoriesAPIs: Bool = false
    
    func fetchData<T: Decodable>(from endPoints: FoodMart.Endpoints) async throws -> T {
        switch endPoints {
                case .foodItems:
            return loadJSON(filename: fileToLoad, type: T.self)
                case .category:
            return loadJSON(filename: categoriesFileToLoad, type: T.self)
                }
    }
    
}

extension MockNetworkManager: FoodServices {
    func getFoodItems() async throws -> [FoodMart.FoodItem] {
        if failFoodItemsAPIs {
            throw NetworkError.unknown
        }
        let foodItems: [FoodItem] = try await fetchData(from: .foodItems)
        return foodItems
    }
    
    func getCategories() async throws -> [FoodMart.FoodCategory] {
        if failCategoriesAPIs {
            throw NetworkError.unknown
        }
        let categories: [FoodCategory] = try await fetchData(from: .category)
        return categories
    }
    
    
}
