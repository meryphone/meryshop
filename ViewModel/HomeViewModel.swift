//
//  HomeViewModel.swift
//  merycap
//
//  Created by stud on 18/11/2025.
//

import Foundation
import SwiftUI
import Combine

class HomeViewModel: ObservableObject {
    @Published var products: [Product] = []
    @Published var searchText: String = ""
    @Published var selectedCategory: ProductCategory? = nil
    private let productStore = ProductStore.shared
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        loadProducts()
        // Observar cambios en el store
        productStore.$products
            .assign(to: &$products)
    }
    
    func loadProducts() {
        products = productStore.products
    }
    
    func toggleLike(for product: Product) {
        productStore.toggleLike(for: product)
    }
    
    var filteredProducts: [Product] {
        products.filter { product in
            matchesSearch(product: product) && matchesCategory(product: product)
        }
    }
    
    private func matchesSearch(product: Product) -> Bool {
        guard !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return true
        }
        let text = searchText.lowercased()
        return product.name.lowercased().contains(text) || product.description.lowercased().contains(text)
    }
    
    private func matchesCategory(product: Product) -> Bool {
        guard let selectedCategory else { return true }
        return product.category == selectedCategory
    }
}

