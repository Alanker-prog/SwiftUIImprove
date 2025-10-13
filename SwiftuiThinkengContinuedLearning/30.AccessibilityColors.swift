//
//  30.AccessibilityColors.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 13.10.2025.
//

import SwiftUI

struct AccessibilityColorsBootcamp: View {
    var body: some View {
        VStack {
            
            Button("Button 1") {
                
            }
            .foregroundStyle(.primary)
            .buttonStyle(.borderedProminent)
            
            
            Button("Button 2") {
                
            }
            .foregroundStyle(.primary)
            .buttonStyle(.borderedProminent)
            .tint(.orange)
            
            
            Button("Button 3") {
                
            }
            .foregroundStyle(.white)
            .foregroundStyle(.primary)
            .buttonStyle(.borderedProminent)
            .tint(.green)
            
            
            Button("Button 4") {
                
            }
            .foregroundStyle(.green)
            .foregroundStyle(.primary)
            .buttonStyle(.borderedProminent)
            .tint(.purple)
        }
    }
}

#Preview {
    AccessibilityColorsBootcamp()
}
