
//
//  ProductStore.swift
//  merycap
//
//  Created by stud on 18/11/2025.
//

import Foundation

class ProductStore: ObservableObject {
    static let shared = ProductStore() // Singleton 
    
    @Published var products: [Product] = []
    @Published var likedProducts: [Product] = []
    @Published var cartItems: [CartItem] = []
    
    private init() {
        loadSampleProducts()
        loadSampleLikes()
    }
    
    func loadSampleProducts() {
        
        // Productos de ejemplo basados en los prototipos
        let sampleProducts = [
            Product(name: "Denim Jacket",
                    price: 300,
                    imageName: "denim_jacket",
                    description: "Light blue cropped denim jacket",
                    sizes: ["XS", "S", "M", "L"], 
                    category: .jackets,
                    isLiked: true),
            
            Product(name: "High Heel Boot",
                    price: 600,
                    imageName: "high_heel_boot",
                    description: "100% Feather High Heel",
                    sizes: ["36", "37", "38", "39", "40"], category: .shoes,
                    isLiked: true),
            
            Product(name: "Leather Tote Bag" ,
                    price: 235,
                    imageName: "tote_bag",
                    description: "Black leather tote bag with gold hardware",
                    sizes: ["36", "37", "38", "39", "40"],
                    category: .bags,
                    isLiked: true),
            
            
            Product(name: "Pearl Necklace",
                    price: 450,
                    imageName: "pearl_necklace",
                    description: "Multi-strand pearl necklace",
                    sizes: ["Onlysize"], 
                    category: .jewelry,
                    isLiked: true),
            
            Product(name: "Black Dress",
                    price: 520,
                    imageName: "black_dress",
                    description: "Long black dress with waist tie detail",
                    sizes: ["XS", "S", "M", "L"],
                    category: .tshirts,
                    isLiked: false),
            
            Product(name: "City Shoes",
                    price: 260,
                    imageName: "city_shoes.png",
                    description: "Black urban sneakers with textured sole",
                    sizes: ["38", "39", "40", "41", "42"],
                    category: .shoes,
                    isLiked: false),
            
            Product(name: "Cat t-shirt",
                    price: 80,
                    imageName: "cat_tshirt.png",
                    description: "White cotton t-shirt with cat print",
                    sizes: ["S", "M", "L", "XL"],
                    category: .tshirts,
                    isLiked: false),
            
            Product(name: "Denim Jacket Bomber",
                    price: 340,
                    imageName: "denim_jacket_bomber",
                    description: "Oversized bomber-style denim jacket",
                    sizes: ["S", "M", "L"],
                    category: .jackets,
                    isLiked: false),
            
            Product(name: "Denim Pants",
                    price: 190,
                    imageName: "denim_pants",
                    description: "Straight fit light wash denim pants",
                    sizes: ["XS", "S", "M", "L"],
                    category: .pants,
                    isLiked: false),
            
            Product(name: "Denim Skirt",
                    price: 150,
                    imageName: "denim_skirt.png",
                    description: "Denim-style short sleeve t-shirt",
                    sizes: ["S", "M", "L"],
                    category: .pants,
                    isLiked: false),
            
            Product(name: "Goat Jacket",
                    price: 410,
                    imageName: "goat_jacket.png",
                    description: "Brown faux shearling jacket",
                    sizes: ["S", "M", "L"],
                    category: .jackets,
                    isLiked: false),
            
            Product(name: "Golden Bag",
                    price: 320,
                    imageName: "golden_bag",
                    description: "Small black bag with golden chain strap",
                    sizes: ["Onlysize"],
                    category: .bags,
                    isLiked: false),
            
            Product(name: "Leather Jacket",
                    price: 650,
                    imageName: "leather_jacket.png",
                    description: "Black cropped leather jacket",
                    sizes: ["S", "M", "L"],
                    category: .jackets,
                    isLiked: false),
            
            Product(name: "Pijama Pants",
                    price: 110,
                    imageName: "pijama_pants.png",
                    description: "Soft black wide-leg pajama pants",
                    sizes: ["XS", "S", "M", "L"],
                    category: .pants,
                    isLiked: false),
            
            Product(name: "Straight Pants",
                    price: 180,
                    imageName: "straight_pants.png",
                    description: "Black straight-leg tailored pants",
                    sizes: ["XS", "S", "M", "L"],
                    category: .pants,
                    isLiked: false),
            
            Product(name: "Strike Boots",
                    price: 290,
                    imageName: "strike_boots.png",
                    description: "Chunky black combat boots",
                    sizes: ["37", "38", "39", "40", "41"],
                    category: .shoes,
                    isLiked: false),
            
            Product(name: "Basic V T-Shirt",
                    price: 70,
                    imageName: "V_tshirt.png",
                    description: "Olive green V-neck cotton t-shirt",
                    sizes: ["S", "M", "L", "XL"],
                    category: .tshirts,
                    isLiked: false)
        ]
        
        products = sampleProducts
    }
    
    func loadSampleLikes() {
        // Cargar productos liked
        likedProducts = products.filter { $0.isLiked }
    }
    
    func toggleLike(for product: Product) {
        if let index = products.firstIndex(where: { $0.id == product.id }) {
            products[index].isLiked.toggle()
            
            if products[index].isLiked {
                if !likedProducts.contains(where: { $0.id == product.id }) {
                    likedProducts.append(products[index])
                }
            } else {
                likedProducts.removeAll { $0.id == product.id }
            }
        }
    }
    
    func getLikedProducts() -> [Product] {
        return products.filter { $0.isLiked }
    }
    
    func addToCart(product: Product, size: String, quantity: Int = 1) {
        guard !size.isEmpty else { return }
        
        if let existingIndex = cartItems.firstIndex(where: { $0.product.id == product.id && $0.size == size }) {
            cartItems[existingIndex].quantity += quantity
        } else {
            let newItem = CartItem(product: product, size: size, quantity: quantity)
            cartItems.append(newItem)
        }
    }
    
    func totalCartPrice() -> Double {
        cartItems.reduce(0) { $0 + ($1.product.price * Double($1.quantity)) }
    }
}

