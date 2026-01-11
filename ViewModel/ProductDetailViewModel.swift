//
//  ProductDetailViewModel.swift
//  merycap
//
//  Created by stud on 18/11/2025.
//

import Foundation
import SwiftUI

class ProductDetailViewModel: ObservableObject {
    @Published var product: Product
    private let productStore = ProductStore.shared
    
    init(product: Product) {
        self.product = product
    }
    
    var isLiked: Bool {
        product.isLiked
    }
    
    func toggleLike() {
        productStore.toggleLike(for: product)
        if let updatedProduct = productStore.products.first(where: { $0.id == product.id }) {
            product = updatedProduct
        }
    }
    
    func addToCart(size: String) {
        productStore.addToCart(product: product, size: size)
    }
}

