//
//  FoodItemListVMTests.swift
//  FoodMartTests
//
//  Created by Prasha Maskey on 2025-11-24.
//

import XCTest
@testable import FoodMart

@MainActor
final class FoodItemListVMTests: XCTestCase {
    
    var viewModel: FoodItemsListViewModel!
    var mock: MockNetworkManager!

    override func setUp() {
        super.setUp()
        mock = MockNetworkManager()
        viewModel = FoodItemsListViewModel(network: mock)
    }
    
    override func tearDown() {
        super.tearDown()
        viewModel = nil
    }
    
    func testFetchFoodItemsSuccessfully() async {
        mock.fileToLoad = "FoodItems"

        await viewModel.load()
        
        XCTAssertEqual(viewModel.foodItems.count, 3)
        XCTAssertEqual(viewModel.foodItems.first?.name, "Bananas")
    }

    func testFetchCategoriesSuccessfully() async {
        mock.fileToLoad = "FoodCategory"

        await viewModel.load()
        
        XCTAssertEqual(viewModel.categories.count, 2)
        XCTAssertEqual(viewModel.categories.first?.name, "Produce")
    }
    
    func testFetchFoodItemsFailed() async {
        mock.fileToLoad = "FoodItems"
        mock.failFoodItemsAPIs = true

        await viewModel.load()
        
        XCTAssertEqual(viewModel.foodItems.count, 0)
    }
    
    func testFetchCategoryFailed() async {
        mock.fileToLoad = "FoodCategory"
        mock.failCategoriesAPIs = true

        await viewModel.load()
        
        XCTAssertEqual(viewModel.categories.count, 0)
    }

    func testFilterBySelectedCategory() async {
        await viewModel.load()
        
        // No filters --- show all
        viewModel.selectedCategory = []
        XCTAssertEqual(viewModel.filteredFoodItems.count, 3)

        // Filter category produce
        viewModel.selectedCategory = ["pr1"]
        XCTAssertEqual(viewModel.filteredFoodItems.count, 2)

        // Filter category asianfood
        viewModel.selectedCategory = ["as2"]
        XCTAssertEqual(viewModel.filteredFoodItems.count, 1)
        XCTAssertEqual(viewModel.filteredFoodItems.first?.name, "Rice Noodles")
        
        // Filter multiple category
        viewModel.selectedCategory = ["as2", "pr1"]
        XCTAssertEqual(viewModel.filteredFoodItems.count, 3)
        XCTAssertNotEqual(viewModel.filteredFoodItems.count, 0)
    }
    
    func testToggleCategory() {
        XCTAssertTrue(viewModel.selectedCategory.isEmpty)
        
        viewModel.toggleCategory("pr1")
        XCTAssertTrue(viewModel.selectedCategory.contains("pr1"))
        
        viewModel.toggleCategory("pr1")
        XCTAssertFalse(viewModel.selectedCategory.contains("pr1"))
    }
    
    func testLoadSuccess() async {
        mock.fileToLoad = "FoodItems"
        mock.categoriesFileToLoad = "FoodCategory"

        mock.failCategoriesAPIs = false
        mock.failFoodItemsAPIs = false

        await viewModel.load()
            
        XCTAssertEqual(viewModel.foodItems.count, 3)
        XCTAssertEqual(viewModel.categories.count, 2)
        XCTAssertEqual(viewModel.state, .loaded)
    }
    
    func testInitialState() {
        XCTAssertEqual(viewModel.state, .idle)
        XCTAssertTrue(viewModel.foodItems.isEmpty)
        XCTAssertTrue(viewModel.categories.isEmpty)
        XCTAssertFalse(viewModel.showFilterSheet)
    }
    
    func testLoadFailsWhenCategoriesFail() async {
        mock.failCategoriesAPIs = true

        await viewModel.load()

        switch viewModel.state {
        case .error(let message):
            XCTAssertNotNil(message)
        default:
            XCTFail("Expected error state")
        }
    }
    
}
