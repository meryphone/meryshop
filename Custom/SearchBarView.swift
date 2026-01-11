//
//  SearchBarView.swift
//  merycap
//
//  Created by stud on 18/11/2025.
//

import SwiftUI

struct SearchBarView: View {
    @Binding var searchText: String
    
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(appBlue)
                .font(.system(size: 16))
            
            TextField("What are you looking for?", text: $searchText)
                .font(.system(size: 16))
                .foregroundColor(.black)
            
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .overlay(
            Rectangle()
                .frame(height: 1)
                .foregroundColor(appBlue)
                .offset(y: 20)
        )
    }
}

