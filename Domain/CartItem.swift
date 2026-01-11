//
//  CartItem.swift
//  merycap
//
//  Created by stud on 18/11/2025.
//

import Foundation

struct CartItem: Identifiable {
    let id: UUID
    let product: Product
    let size: String
    var quantity: Int
    
    init(id: UUID = UUID(), product: Product, size: String, quantity: Int = 1) {
        self.id = id
        self.product = product
        self.size = size
        self.quantity = quantity
    }
}

