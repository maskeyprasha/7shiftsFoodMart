//
//  FoodItemsListViewModel.swift
//  FoodMart
//
//  Created by Prasha Maskey on 2025-11-22.
//

import Foundation

@MainActor
final class FoodItemsListViewModel: ObservableObject {
    @Published var foodItems: [FoodItem] = []
    @Published var categories: [FoodCategory] = []
    @Published var selectedCategory: Set<String> = []
    @Published var state: AppState = .idle
    @Published var showFilterSheet = false
    
    private let network: FoodServices
    
    init(network: FoodServices = NetworkManager()) {
        self.network = network
    }
    
    func load() async {
        state = .loading
        do {
            async let foods: [FoodItem] = try await network.getFoodItems()
            async let categories: [FoodCategory] = try await network.getCategories()
            let (foodResponse, categoryResponse) = try await (foods, categories)
            self.foodItems = foodResponse
            self.categories = categoryResponse
            state = .loaded
        } catch {
            state = .error(message: "Error Fetching")
        }
    }
    
    func getCategoryName(forUUID uuid: String) -> String {
        self.categories.first(where: { $0.id == uuid })?.name ?? "Unknown Category"
    }
    
    var filteredFoodItems: [FoodItem] {
        if selectedCategory.isEmpty {
            return foodItems
        }
        return foodItems.filter {
            selectedCategory.contains($0.categoryUUID)
        }
    }
    
    func toggleCategory(_ uuid: String) {
        if selectedCategory.contains(uuid) {
            selectedCategory.remove(uuid)
        }
        else {
            selectedCategory.insert(uuid)
        }
    }
    
    
}
