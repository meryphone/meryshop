//
//  BottomTabBar.swift
//  merycap
//
//  Created by stud on 18/11/2025.
//

import SwiftUI

struct BottomTabBar: View {
    @Binding var selectedTab: TabItem
    
    enum TabItem: Int {
        case cart = 0
        case search = 1
        case home = 2
        case likes = 3
    }
    
    var body: some View {
        HStack {
            Spacer()
            
            TabBarButton(icon: "bag", tab: .cart, selectedTab: $selectedTab)
            Spacer()
            
            TabBarButton(icon: "magnifyingglass", tab: .search, selectedTab: $selectedTab)
            Spacer()
            
            TabBarButton(icon: "house", tab: .home, selectedTab: $selectedTab)
            Spacer()
            
            TabBarButton(icon: "heart", tab: .likes, selectedTab: $selectedTab)
            
            Spacer()
        }
        .frame(height: 60)
        .background(appBlue)
    }
}

struct TabBarButton: View {
    let icon: String
    let tab: BottomTabBar.TabItem
    @Binding var selectedTab: BottomTabBar.TabItem
    
    var body: some View {
        Button(action: {
            selectedTab = tab
        }) {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(.white)
        }
    }
}

