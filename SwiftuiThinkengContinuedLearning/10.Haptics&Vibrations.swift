//
//  10.Haptics&Vibrations.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 17.09.2025.
//

import SwiftUI

class HapticManager {
    
    static let instance = HapticManager()
    
    func notification(type: UINotificationFeedbackGenerator.FeedbackType) {
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(type)
    }
    
    
    func inpact(style: UIImpactFeedbackGenerator.FeedbackStyle) {
        let generator = UIImpactFeedbackGenerator(style: style)
        generator.impactOccurred()
    }
}

struct HapticsVibrationsBootcamp: View {
    var body: some View {
        VStack(spacing: 20.0) {
            Button("success") {HapticManager.instance.notification(type: .success)}
            Button("error") {HapticManager.instance.notification(type: .error)}
            Button("warning") {HapticManager.instance.notification(type: .warning)}
            Divider()
            Button("heavy") {HapticManager.instance.inpact(style: .heavy)}
            Button("light") {HapticManager.instance.inpact(style: .light)}
            Button("medium") {HapticManager.instance.inpact(style: .medium)}
            Button("rigid") {HapticManager.instance.inpact(style: .rigid)}
            Button("soft") {HapticManager.instance.inpact(style: .soft)}
        }
    }
}

#Preview {
    HapticsVibrationsBootcamp()
}
