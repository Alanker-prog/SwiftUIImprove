//
//  5.ScrollViewReader.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 11.09.2025.
//

//MARK: ScrollViewReader Устарел! Новая версия ScrollViewPaging смотреть урок №34

import SwiftUI

struct ScrollViewReaderBootcamp: View {
    @State var scrollToIndex: Int = 0
    @State var textFieldText: String = ""
    
    
    var body: some View {
        VStack {
            TextField("Enter here...", text: $textFieldText)
                .frame(height: 55)
                .border(Color.gray)
                .padding(.horizontal)
                .keyboardType(.numberPad)
        }
        
        
        ScrollView {
            ScrollViewReader { proxy in
                
                Button("Scroll to") {
                    withAnimation(.spring()) {
                        if let index = Int(textFieldText){
                            scrollToIndex = index
                        }
                    }
                }
                    
                    ForEach(0..<50) { index in
                        Text ("This is Item \(index)")
                            .font(.headline)
                            .frame(height: 200)
                            .frame(maxWidth:.infinity)
                            .background(Color.white.cornerRadius(10))
                            .shadow(radius: 10)
                            .padding()
                            .id(index)
                    }
                    .onChange(of: scrollToIndex, perform: { value in
                        withAnimation(.spring()) {
                            proxy.scrollTo(value, anchor: .top)
                        }
                    })
                    
                
            }
        }
    }
}

#Preview {
    ScrollViewReaderBootcamp()
}
