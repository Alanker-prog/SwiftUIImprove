//
//  9.Sounds.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 16.09.2025.
//

import SwiftUI
import AVKit

class SoundManager {
    
    static let instance = SoundManager()
    
    var player: AVAudioPlayer?
    
    enum SoundOption: String {
        case Badum1
        case Tada2
    }
    
    
    func playSound(sound: SoundOption ) {
        
        guard let url = Bundle.main.url(forResource: sound.rawValue, withExtension: "mp3") else { return }
        
        do {
            player = try AVAudioPlayer(contentsOf: url)
            player?.play()
        } catch let eror {
            print ("Error playing sound.\(eror.localizedDescription)")
        }
        
    }
}

struct SoundsBootcamp: View {
    var body: some View {
        VStack(spacing: 30.0) {
            Button("Play sound 1") {
                SoundManager.instance.playSound(sound: .Badum1)
            }
            
            Button("Play sound 2") {
                SoundManager.instance.playSound(sound: .Tada2)
            }
        }
    }
}

#Preview {
    SoundsBootcamp()
}
