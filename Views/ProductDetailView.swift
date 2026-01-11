import SwiftUI

struct ProductDetailView: View {
    let product: Product
    @ObservedObject var viewModel: ProductDetailViewModel
    @Environment(\.presentationMode) var presentationMode
    @State private var selectedSize: String = ""
    @State private var showAddedMessage: Bool = false
    
    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                // Header with back button
                HStack {
                    Button(action: {
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Image(systemName: "arrow.left")
                            .foregroundColor(.white)
                            .font(.system(size: 18, weight: .semibold))
                    }
                    .padding(.leading, 16)
                    
                    Spacer()
                }
                .frame(height: 60)
                .background(appBlue)
                .padding(.top, 50)
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        // Product Image
                        Rectangle()
                            .fill(Color.gray.opacity(0.2))
                            .frame(height: 400)
                            .overlay(
                                Image(product.imageName)
                                    .resizable()
                                    .scaledToFill()     
                                    .clipped()   
                                    .font(.system(size: 80))
                                    .foregroundColor(.gray)
                            )
                            .cornerRadius(0)
                        
                        // Product Info
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(product.name.uppercased())
                                    .font(.system(size: 18, weight: .bold))
                                    .foregroundColor(appBlue)
                                
                                Text("\(Int(product.price))$")
                                    .font(.system(size: 20, weight: .semibold))
                                    .foregroundColor(appBlue)
                            }
                            
                            Spacer()
                            
                            Button(action: {
                                viewModel.toggleLike()
                            }) {
                                Image(systemName: viewModel.product.isLiked ? "heart.fill" : "heart")
                                    .foregroundColor(.black)
                                    .font(.system(size: 24))
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 20)
                        
                        // Size Selection
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Select Size")
                                .font(.system(size: 16, weight: .medium))
                                .foregroundColor(.black)
                                .padding(.horizontal, 20)
                            
                            HStack(spacing: 12) {
                                ForEach(product.sizes, id: \.self) { size in
                                    Button(action: {
                                        selectedSize = size
                                    }) {
                                        Text(size)
                                            .font(.system(size: 16, weight: .semibold))
                                            .foregroundColor(selectedSize == size ? .white : appBlue)
                                            .frame(width: 70, height: 50)
                                            .background(selectedSize == size ? appBlue : appBlue.opacity(0.15))
                                            .cornerRadius(8)
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 8)
                                                    .stroke(appBlue, lineWidth: 1)
                                            )
                                    }
                                }
                            }
                            .padding(.horizontal, 20)
                        }
                        .padding(.top, 20)
                        
                        // Add to Cart Button
                        Button(action: {
                            guard !selectedSize.isEmpty else { return }
                            viewModel.addToCart(size: selectedSize)
                            showAddedMessage = true
                            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                                showAddedMessage = false
                            }
                        }) {
                            Text("ADD TO CART")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .frame(height: 55)
                                .background(appBlue)
                                .cornerRadius(8)
                        }
                        .disabled(selectedSize.isEmpty)
                        .opacity(selectedSize.isEmpty ? 0.6 : 1)
                        .padding(.horizontal, 20)
                        .padding(.top, 30)
                        .padding(.bottom, 40)
                        
                        Spacer().frame(height: 80)
                    }
                }
                .background(Color.white)
            }
            .ignoresSafeArea(.keyboard)
            .background(Color.white)
            .navigationBarHidden(true)
            .onAppear {
                selectedSize = product.sizes.first ?? ""
            }
            
            // NOTIFICATION FROM TOP 
            VStack {
                if showAddedMessage {
                    VStack {
                        HStack {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(.green)
                                .font(.title2)
                            
                            VStack(alignment: .leading) {
                                Text("Added to cart!")
                                    .font(.headline)
                                    .fontWeight(.semibold)
                                Text("Size: \(selectedSize)")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            
                            Spacer()
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(12)
                        .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: 5)
                    }
                    .padding()
                    .transition(.asymmetric(
                        insertion: .move(edge: .top).combined(with: .opacity),
                        removal: .move(edge: .top).combined(with: .opacity)
                    ))
                }
                
                Spacer()
            }
            .animation(.easeInOut(duration: 0.4), value: showAddedMessage)

        }
    }
}

#Preview {
    ProductDetailView(
        product: Product(name: "High Heel Boot", price: 600, imageName: "boot"),
        viewModel: ProductDetailViewModel(product: Product(name: "High Heel Boot", price: 600, imageName: "boot"))
    )
}

