//
//  ThankYouView.swift
//  merycap
//
//  Created by Assistant on 09/12/2025.
//

import SwiftUI
import AVFoundation

class SoundPlayer: ObservableObject {
    var audioPlayer: AVAudioPlayer?
    
    func playSound() {
        guard let url = Bundle.main.url(forResource: "thanks_for_buying", withExtension: "mp3") else {
            print("Could not find thanks_for_buying.mp3")
            return
        }
        
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
            try AVAudioSession.sharedInstance().setActive(true)
            
            audioPlayer = try AVAudioPlayer(contentsOf: url)
            audioPlayer?.prepareToPlay()
            audioPlayer?.play()
        } catch {
            print("Error playing thanks_for_buying.mp3: \(error.localizedDescription)")
        }
    }
}

struct ThankYouView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var soundPlayer = SoundPlayer()
    
    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()
            
            VStack(spacing: 30) {
                Text("THANKS FOR BUYING")
                    .font(.system(.largeTitle, design: .serif))
                    .foregroundColor(appBlue)
                    .kerning(2)
                
                Button(action: {
                    dismiss()
                }) {
                    Text("BACK TO SHOP")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                        .padding(.horizontal, 40)
                        .padding(.vertical, 14)
                        .background(appBlue)
                        .cornerRadius(8)
                }
            }
        }
        .onAppear {
            soundPlayer.playSound()
        }
    }
}

#Preview {
    ThankYouView()
}

