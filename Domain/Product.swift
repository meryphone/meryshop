//
//  Product.swift
//  merycap
//
//  Created by stud on 18/11/2025.
//

import Foundation

enum ProductCategory: String, Codable, CaseIterable, Identifiable {
    case tshirts
    case pants
    case jewelry
    case shoes
    case jackets
    case bags
    
    var id: String { rawValue }
    
    var displayName: String {
        switch self {
        case .tshirts: return "T-Shirts"
        case .pants: return "Pants"
        case .jewelry: return "Jewelry"
        case .shoes: return "Shoes"
        case .jackets: return "Jackets"
        case .bags: return "Bags"
        }
    }
}

struct Product: Identifiable, Codable {
    let id: UUID
    let name: String
    let price: Double
    let imageName: String
    let description: String
    let sizes: [String]
    let category: ProductCategory
    var isLiked: Bool
    
    init(
        id: UUID = UUID(),
        name: String,
        price: Double,
        imageName: String,
        description: String = "",
        sizes: [String] = ["S", "M", "L"],
        category: ProductCategory = .camisetas,
        isLiked: Bool = false
    ) {
        self.id = id
        self.name = name
        self.price = price
        self.imageName = imageName
        self.description = description
        self.sizes = sizes
        self.category = category
        self.isLiked = isLiked
    }
}

