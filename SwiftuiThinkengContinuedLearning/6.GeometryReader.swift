//
//  6.GeometryReader.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 12.09.2025.
//

import SwiftUI

struct GeometryReaderBootcamp: View {
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack {
                ForEach(0..<20) { index in
                    GeometryReader { geometry in
                        Rectangle()
                            .cornerRadius(20)
                            .rotation3DEffect(
                                Angle(degrees: getPercentage(geo: geometry) * 40),
                                axis: (x: 0, y: 1, z: 0))
                    }
                    .frame(width: 300, height: 250)
                    .padding()
                        
                }
                
            }
            
        }
        
    }
   // ❌ MARK: КАК РАБОТАЕТ ЭТО ЛОГИКА НЕ ПОНИМАЮ НО ВЕРНУСЬ К ЭТОМУ ПОЗЖЕ
   func getPercentage(geo: GeometryProxy) -> Double {
       let maxDistance = UIScreen.main.bounds.width / 2
       let currentX = geo.frame(in: .global).midX
       return Double(1 - (currentX / maxDistance))
        
    }
    
}
/*
 Если мы используем в этом примере .frame(width: UIScreen.main.size.width * 0.6) для разделения Rectangle() и если в нашем приложении есть горизонтальная орентация то фигуры будут отображаться не корректноо(проше говоря при вовороте телефона соотношение будет неправельным, красный Rectangle() будет гараздо меньше чем нужно )
 Как раз в этом случае нам поможет GeometryReader пишем его и встовляем в его тело наш код с Rectangle() и он высчитывает общую площадь границ устройства и при смене ориентации отображает правельное соотнощение фигур (тоесть если красный Rectangle() занимает 60% экрана , то при повроте телефона в горизонтальное положение красная фигура будет занимать также 60% экрана)❌ НО НЕДЬЗЯ ИСПОЛЬЗОВАТЬ GeometryReader ПОВСЕМЕСТНО МОЖЕТ ЗАМЕДЛИТЬ ПРИЛОЖЕНИЕ ИПОЛЬЗУЙ ТАМ ГДЕ ДЕЙСТВИТЕЛЬНО ЭТО НУЖНО,
 */
//struct GeometryReaderBootcamp: View {
//    var body: some View {
//        GeometryReader { geometry in
//            HStack(spacing: 0.0) {
//               Rectangle()
//                    .fill(Color.red)
//                    .frame(width: geometry.size.width * 0.6)
//                   // .frame(width: UIScreen.main.size.width * 0.6)
//                Rectangle()
//                    .fill(Color.blue)
//            }
//        }
//        
//    }
//}

#Preview {
    GeometryReaderBootcamp()
}
