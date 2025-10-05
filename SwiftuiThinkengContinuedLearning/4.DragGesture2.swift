//
//  4.DragGesture2.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 11.09.2025.
//

import SwiftUI

struct DragGestureTwo: View {
    
    @State var startingOffsetY: CGFloat = UIScreen.main.bounds.height * 0.83
    @State var currentDragOffsetY: CGFloat = 0
    @State var endingOffsetY: CGFloat = 0
    
    var body: some View {
        ZStack {
            Color.green.ignoresSafeArea()
            
            MySignUpView()
                .offset(y: startingOffsetY)
                .offset(y: currentDragOffsetY)
                .offset(y: endingOffsetY)
                .gesture(
                    DragGesture()
                        .onChanged { value in
                            withAnimation(.spring()) {
                                currentDragOffsetY = value.translation.height
                            }
                        }
                        .onEnded { value in
                            withAnimation(.spring()) {
                                if currentDragOffsetY < -250 {
                                    endingOffsetY = -startingOffsetY
                                } else if endingOffsetY != 0 && currentDragOffsetY > 250 {
                                    endingOffsetY = 0
                                }
                                    currentDragOffsetY = 0
                                }
                            }
                )
            
           Text("\(currentDragOffsetY)")
            
        }
        .ignoresSafeArea(edges: .bottom)
    }
}

#Preview {
    DragGestureTwo()
}

struct MySignUpView: View {
    var body: some View {
        VStack(spacing: 20.0) {
            Image(systemName: "chevron.up")
                .padding(.top)
            Text("Sign up")
                .font(.headline)
                .fontWeight(.bold)
            
            Image(systemName: "flame.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 80, height: 80)
            
            Text("Тут нам нужны коментарии для того что бы понять как работает DragGesture в SwiftUI")
                .multilineTextAlignment(.center)
            
            Text("CREATE AN ACCOUNT")
                .foregroundStyle(.white)
                .padding(15)
                .padding(.horizontal, 40)
                .background(Color.blue.cornerRadius(10))
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: 800)
        .background(Color.white.cornerRadius(30))
    }
}
