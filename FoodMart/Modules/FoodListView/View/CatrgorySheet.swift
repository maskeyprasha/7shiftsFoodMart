//
//  CatrgorySheetView.swift
//  FoodMart
//
//  Created by Prasha Maskey on 2025-11-24.
//
import SwiftUI

struct CategorySheet: View {
    @ObservedObject var viewModel: FoodItemsListViewModel

    var body: some View {
        BottomSheet {
            ScrollView {
                LazyVStack(spacing: .midSpacing) {
                    ForEach(viewModel.categories) { category in
                        Toggle(isOn: Binding(
                            get: { viewModel.selectedCategory.contains(category.id) },
                            set: { _ in viewModel.toggleCategory(category.id)
                            }
                        )) {
                            Text(category.name)
                                .font(.body)
                        }
                        .toggleStyle(.switch)
                    }
                }
                .padding(.smallSpacing)
            }
        }
        .presentationDetents([.fraction(0.38)])
    }
}
