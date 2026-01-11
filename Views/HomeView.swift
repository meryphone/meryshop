//
//  HomeView.swift
//  merycap
//
//  Created by stud on 18/11/2025.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Header
                CustomNavigationBar(title: "MERYCAP")
                    .padding(.top, 50)
                
                // Search Bar
                SearchBarView(searchText: $viewModel.searchText)
                    .padding(.horizontal, 16)
                    .padding(.top, 16)
                
                // Category Filters
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        CategoryFilterChip(
                            title: "All",
                            isSelected: viewModel.selectedCategory == nil
                        ) {
                            viewModel.selectedCategory = nil
                        }
                        
                        ForEach(ProductCategory.allCases) { category in
                            CategoryFilterChip(
                                title: category.displayName,
                                isSelected: viewModel.selectedCategory == category
                            ) {
                                viewModel.selectedCategory = category
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                }
                
                // Products Grid
                ScrollView {
                    LazyVGrid(columns: [
                        GridItem(.flexible(), spacing: 12),
                        GridItem(.flexible(), spacing: 12)
                    ], spacing: 16) {
                        ForEach(viewModel.filteredProducts) { product in
                            NavigationLink(destination: ProductDetailView(product: product, viewModel: ProductDetailViewModel(product: product))) {
                                ProductCardView(
                                    product: product,
                                    showAddToCart: false,
                                    onLikeTapped: {
                                        viewModel.toggleLike(for: product)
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
            }.background(Color.white)
                .navigationBarHidden(true)
        }   
    }
}

#Preview {
    HomeView()
}

struct CategoryFilterChip: View {
    let title: String
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            Text(title)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(isSelected ? .white : appBlue)
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(isSelected ? appBlue : Color.white)
                .cornerRadius(16)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(appBlue, lineWidth: 1)
                )
        }
    }
}
