//
//  ContentView.swift
//  merycap
//
//  Created by stud on 18/11/2025.
//

import SwiftUI
import AVKit
import AVFoundation

struct WelcomeView: View {
    @State private var player: AVPlayer? = nil
    
    var body: some View {
        VStack {
            HStack{
                
                Image(systemName: "laurel.leading")
                    .font(.system(size: 30))
                    .foregroundColor(Color(red: 18/255.0, green: 44/255.0, blue: 79/255.0))
                
                Text("MERYCAP")
                    .font(.system(.title, design: .serif))
                    .foregroundColor(Color(red: 18/255.0, green: 44/255.0, blue: 79/255.0))
                    .padding(.top, 20)
                    .kerning(5.0)
                
                Image(systemName: "laurel.trailing")
                    .font(.system(size: 30))
                    .padding(.leading, -5.4)
                    .foregroundColor(Color(red: 18/255.0, green: 44/255.0, blue: 79/255.0))
                
            }
            
            Text("BY MARIA CAPILLA")
                .font(.system(.subheadline, design: .serif))
                .foregroundColor(Color(red: 18/255.0, green: 44/255.0, blue: 79/255.0))
                .padding(.bottom, 100)
            
            // Video area
            if let player = player {
                VideoPlayer(player: player)
                    .frame(width: 290 ,height: 390)
                    .onAppear {
                        player.play()
                    }
            }
        }
        .padding()
        .onAppear(perform: setupPlayer)
        .onDisappear {
            player?.pause()
        }
    }
    
    private func setupPlayer() {
        
        if let path = Bundle.main.path(forResource: "WelcomeVideo", ofType: "mov") {
            let url = URL(fileURLWithPath: path)
            let playerItem = AVPlayerItem(url: url)
            let newPlayer = AVPlayer(playerItem: playerItem)
            newPlayer.actionAtItemEnd = .none
            
            NotificationCenter.default.addObserver(forName: .AVPlayerItemDidPlayToEndTime, object: playerItem, queue: .main) { _ in
                newPlayer.seek(to: .zero)
                newPlayer.play()
            }
            
            self.player = newPlayer
        } else {
            self.player = nil
        }
    }
}

#Preview {
    WelcomeView()
}
