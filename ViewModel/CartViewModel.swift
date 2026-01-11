//
//  CartViewModel.swift
//  merycap
//
//  Created by stud on 18/11/2025.
//

import Foundation
import SwiftUI
import Combine

class CartViewModel: ObservableObject {
    @Published var cartItems: [CartItem] = []
    private let productStore = ProductStore.shared
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        // Observar cambios en el store
        productStore.$cartItems
            .assign(to: &$cartItems)
    }
    
    var totalPrice: Double {
        productStore.totalCartPrice()
    }
    
    var formattedTotal: String {
        String(format: "%.2f $", totalPrice)
    }
}

