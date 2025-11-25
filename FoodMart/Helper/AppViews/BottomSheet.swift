//
//  BottomSheet.swift
//  FoodMart
//
//  Created by Prasha Maskey on 2025-11-23.
//

import SwiftUI

struct BottomSheet<Content: View>: View {
    let content: () -> Content

    init(@ViewBuilder content: @escaping () -> Content) {
        self.content = content
    }

    var body: some View {
        VStack() {
            RoundedRectangle(cornerRadius: 3)
                           .frame(width: 36, height: 4)
                           .foregroundColor(Color.secondary.opacity(0.4))
                           .padding(.top, 8)
            content()
                .padding(.top, 10)

        }
        .padding(.horizontal)
    }
}
