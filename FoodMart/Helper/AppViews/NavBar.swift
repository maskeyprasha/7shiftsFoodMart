//
//  NavBar.swift
//  FoodMart
//
//  Created by Prasha Maskey on 2025-11-24.
//

import SwiftUI

struct NavBar: View {
    
    var onFilterTap: (() -> Void)? = nil
    var title: String = AppStrings.foodTitle
    var buttonTitle: String = AppStrings.filterButton
    
    var body: some View {
        HStack {
            Text(title)
                .font(.largeTitle)
                .bold()
            Spacer()
            Button(buttonTitle) {
                withAnimation {
                    onFilterTap?()
                }
            }
        }.padding(.horizontal)
    }
}
