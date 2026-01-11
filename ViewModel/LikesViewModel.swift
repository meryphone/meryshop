//
//  LikesViewModel.swift
//  merycap
//
//  Created by stud on 18/11/2025.
//

import Foundation
import SwiftUI
import Combine

class LikesViewModel: ObservableObject {
    @Published var likedProducts: [Product] = []
    private let productStore = ProductStore.shared
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        loadLikedProducts()
        // Observar cambios en el store
        productStore.$products
            .sink { [weak self] _ in
                self?.loadLikedProducts()
            }
            .store(in: &cancellables)
    }
    
    func loadLikedProducts() {
        likedProducts = productStore.getLikedProducts()
    }
    
    func toggleLike(for product: Product) {
        productStore.toggleLike(for: product)
    }
}

