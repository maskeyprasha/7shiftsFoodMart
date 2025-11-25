//
//  ErrorView.swift
//  FoodMart
//
//  Created by Prasha Maskey on 2025-11-22.
//

import SwiftUI

struct ErrorView: View {
    
    var action: () -> Void = {}
    
    var body: some View {
        VStack {
            Spacer()
            Text(AppStrings.Error.oopsTitle)
                .font(.title)
                .padding(20)
            Text(AppStrings.Error.oopsMessage)
            Spacer()
            Button(AppStrings.Error.retryButton) {
                 action()
            }
        }
    }
}

#Preview {
    ErrorView()
}
