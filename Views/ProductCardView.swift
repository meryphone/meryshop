//
//  ProductCardView.swift
//  merycap
//
//  Created by stud on 18/11/2025.
//

import SwiftUI

struct ProductCardView: View {
    let product: Product
    let showAddToCart: Bool
    let onLikeTapped: () -> Void
    let onAddToCartTapped: (() -> Void)?
    
    init(product: Product, showAddToCart: Bool = false, onLikeTapped: @escaping () -> Void, onAddToCartTapped: (() -> Void)? = nil) {
        self.product = product
        self.showAddToCart = showAddToCart
        self.onLikeTapped = onLikeTapped
        self.onAddToCartTapped = onAddToCartTapped
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Product Image
            Rectangle()
               .fill(Color.gray.opacity(0.2))
                .frame(height: 180)
                .overlay(
                    Image(product.imageName)
                        .resizable()
                        .scaledToFill()     
                        .clipped()   
                        .font(.system(size: 50))
                        .foregroundColor(.gray)
                )
                .cornerRadius(8)
            
            // Price and Like Button
            HStack {
                Text("\(Int(product.price)) $")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.black)
                
                Spacer()
                
                Button(action: onLikeTapped) {
                    Image(systemName: product.isLiked ? "heart.fill" : "heart")
                        .foregroundColor(product.isLiked ? .black : appBlue)
                        .font(.system(size: 18))
                }
            }
            .padding(.top, 8)
            .padding(.horizontal, 4)
            
        }
        .padding(12)
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
    }

}

