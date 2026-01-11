//
//  LikesView.swift
//  merycap
//
//  Created by stud on 18/11/2025.
//

import SwiftUI

struct LikesView: View {
    @StateObject private var viewModel = LikesViewModel()
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Header
                CustomNavigationBar(title: "LIKES")
                    .padding(.top, 50)
                
                // Products Grid
                ScrollView {
                    if viewModel.likedProducts.isEmpty {
                        VStack {
                            Spacer()
                            Text("No liked products yet")
                                .font(.system(size: 18))
                                .foregroundColor(.gray)
                                .padding(.top, 100)
                            Spacer()
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    } else {
                        LazyVGrid(columns: [
                            GridItem(.flexible(), spacing: 12),
                            GridItem(.flexible(), spacing: 12)
                        ], spacing: 16) {
                            ForEach(viewModel.likedProducts) { product in
                                NavigationLink(destination: ProductDetailView(product: product, viewModel: ProductDetailViewModel(product: product))) {
                                    ProductCardView(
                                        product: product,
                                        showAddToCart: true,
                                        onLikeTapped: {
                                            viewModel.toggleLike(for: product)
                                        },
                                        onAddToCartTapped: {
                                            // Add to cart action
                                        }
                                    )
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.top, 20)
                        .padding(.bottom, 80)
                    }
                }
                
                Spacer()
            }
            .background(Color.white)
            .navigationBarHidden(true)
        }
    }
}

#Preview {
    LikesView()
}

