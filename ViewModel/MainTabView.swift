//
//  MainTabView.swift
//  merycap
//
//  Created by stud on 18/11/2025.
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab: BottomTabBar.TabItem = .home
    
    var body: some View {
        ZStack {
            // Content based on selected tab
            Group {
                switch selectedTab {
                case .cart:
                    CartView()
                case .search:
                    HomeView()
                case .home:
                    WelcomeView()
                case .likes:
                    LikesView()
                }
            }
            
            // Bottom Tab Bar
            VStack {
                Spacer()
                BottomTabBar(selectedTab: $selectedTab)
            }
        }
        .edgesIgnoringSafeArea(.all)
        .ignoresSafeArea()
    }
}



#Preview {
    MainTabView()
}

