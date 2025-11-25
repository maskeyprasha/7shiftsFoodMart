//
//  FoodItemCard.swift
//  FoodMart
//
//  Created by Prasha Maskey on 2025-11-24.
//

import SwiftUI

struct FoodItemView: View {
    var price: Double
    var image: String
    var name: String
    var category: String
    
    var body: some View {
        VStack(alignment: .leading) {
            AsyncImage(url: URL(string: image)) { phase in
                switch phase {
                case .empty:
                    Color.gray.opacity(0.4)
                case .success(let img):
                    img.resizable()
                        .scaledToFill()
                case .failure(_):
                    Color.black.opacity(0.4)
                @unknown default:
                    ProgressView()
                }
            }
            .aspectRatio(1, contentMode: .fill)
            .frame(maxWidth: .infinity)
            .cornerRadius(.cornerRadius)
            Text("$" + String(price))
                .font(.title2)
            Text(name)
                .font(.body)
            Text(category)
                .font(.caption2)
        }
    }
}
