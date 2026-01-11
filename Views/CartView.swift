//
//  CartView.swift
//  merycap
//
//  Created by stud on 18/11/2025.
//

import SwiftUI

struct CartView: View {
    @StateObject private var viewModel = CartViewModel()
    @State private var showThankYou: Bool = false
    
    var body: some View {
            VStack(spacing: 0) {
                // Header
                CustomNavigationBar(title: "CART")
                    .padding(.top, 50)
                
                // Cart Items
                ScrollView {
                    if viewModel.cartItems.isEmpty {
                        VStack {
                            Spacer()
                            Text("Your cart is empty")
                                .font(.system(size: 18))
                                .foregroundColor(.gray)
                                .padding(.top, 100)
                            Spacer()
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    } else {
                        VStack(spacing: 16) {
                            ForEach(viewModel.cartItems) { item in
                                CartItemRow(item: item)
                            }
                            
                            CartTotalRow(totalText: viewModel.formattedTotal)
                            
                            Button(action: {
                                if !viewModel.cartItems.isEmpty {
                                    showThankYou = true
                                }
                            }) {
                                Text("CONFIRM AND PAY")
                                    .font(.system(size: 16, weight: .bold))
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 50)
                                    .background(viewModel.cartItems.isEmpty ? Color.gray.opacity(0.4) : appBlue)
                                    .cornerRadius(8)
                            }
                            .disabled(viewModel.cartItems.isEmpty)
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
            .fullScreenCover(isPresented: $showThankYou) {
                ThankYouView()
            }
    }
}

struct CartItemRow: View {
    let item: CartItem
    
    var body: some View {
        
        HStack(spacing: 12) {
            // Product Image
            Rectangle()
                .fill(Color.gray.opacity(0.2))
                .frame(width: 100, height: 100)
                .overlay(
                    Image(item.product.imageName)
                        .resizable()
                        .scaledToFill()     
                        .clipped()   
                        .font(.system(size: 50))
                        .foregroundColor(.gray)
                        .font(.system(size: 40))
                        .foregroundColor(.gray)
                )
                .cornerRadius(8)
            
            // Product Info
            VStack(alignment: .leading, spacing: 8) {
                Text(item.product.name)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.black)
                
                Text("Size: \(item.size)")
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
                
                Text("\(Int(item.product.price))$")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(appBlue)
            }
            
            Spacer()
            
            // Quantity
            VStack {
                Text("Qty: \(item.quantity)")
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
            }
        }
        .padding(12)
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
    }
}

struct CartTotalRow: View {
    let totalText: String
    
    var body: some View {
        HStack {
            Text("Total")
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.black)
            Spacer()
            Text(totalText)
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(appBlue)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.08), radius: 4, x: 0, y: 2)
    }
}

#Preview {
    CartView()
}

