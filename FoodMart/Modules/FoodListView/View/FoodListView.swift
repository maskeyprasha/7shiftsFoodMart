//
//  FoodListView.swift
//  FoodMart
//
//  Created by Prasha Maskey on 2025-11-24.
//

import SwiftUI

struct FoodListView: View {
    @StateObject private var viewModel = FoodItemsListViewModel()
    
    let columns = [
        GridItem(.flexible(), spacing: .midSpacing),
        GridItem(.flexible(), spacing: .midSpacing)
    ]
    
    var body: some View {
        NavigationStack {
            content
                .task { await viewModel.load() }
                .sheet(isPresented: $viewModel.showFilterSheet) {
                    CategorySheet(viewModel: viewModel)
                }
        }
    }
    
    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .idle, .loading:
            ProgressView("Loading…")
            
        case .loaded:
            ScrollView {
                VStack {
                    NavBar { viewModel.showFilterSheet.toggle() }
                    
                    LazyVGrid(columns: columns, spacing: .standardSpacing) {
                        ForEach(viewModel.filteredFoodItems, id: \.id) { item in
                            FoodItemView(price: item.price,
                                         image: item.imageURL,
                                         name: item.name,
                                         category: viewModel.getCategoryName(forUUID: item.categoryUUID))
                        }
                    }
                }
            }
            .padding(.horizontal, .midSpacing)
            
        case .error(_):
            ErrorView {
                Task { await viewModel.load() }
            }
            .padding()
        }
    }
}

#Preview {
    FoodListView()
}
