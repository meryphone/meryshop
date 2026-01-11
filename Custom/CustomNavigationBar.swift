//
//  CustomNavigationBar.swift
//  merycap
//
//  Created by stud on 18/11/2025.
//

import SwiftUI

struct CustomNavigationBar: View {
    let title: String
    let showBackButton: Bool
    let onBackButtonTapped: (() -> Void)?
    
    init(title: String, showBackButton: Bool = false, onBackButtonTapped: (() -> Void)? = nil) {
        self.title = title
        self.showBackButton = showBackButton
        self.onBackButtonTapped = onBackButtonTapped
    }
    
    var body: some View {
        ZStack {
            HStack {
                if showBackButton {
                    Button(action: {
                        onBackButtonTapped?()
                    }) {
                        Image(systemName: "arrow.left")
                            .foregroundColor(.white)
                            .font(.system(size: 18, weight: .semibold))
                    }
                    .padding(.leading, 16)
                }
                Spacer()
            }
            
            HStack(spacing: 8) {
                Image(systemName: "star.fill")
                    .font(.system(size: 16))
                    .foregroundColor(appBlue)
                
                Text(title)
                    .font(.system(.largeTitle, design: .serif))
                    .foregroundColor(appBlue)
                    .kerning(2.0)
                
                Image(systemName: "star.fill")
                    .font(.system(size: 16))
                    .foregroundColor(appBlue)
            }
        }
        .frame(height: 60)
        .frame(maxWidth: .infinity)
        .background(Color.white)
    }
}



let appBlue = Color(red: 18/255, green: 44/255, blue: 79/255)

