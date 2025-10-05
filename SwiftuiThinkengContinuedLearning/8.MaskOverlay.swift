//
//  8.MaskOverlay.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 15.09.2025.
//

import SwiftUI
/*
 ✅ StarsView отображает нижний слой 5 серых звезд через index и цыкл ForEach , а  @State var rating отслеживает и запоминает состояние (это как маленькая карта памяти)
 
 ✅ Поверх StarsView мы наложили желтый Rectangle() в OverlayView через геометрию и задали рамку.frame -> сначала нужно преобразовать ширину rating из Int в CGFloat (width: CGFloat(rating) -> далее rating делим на / 5 и умножаем на полную ширину * geometry.size.width
 
 ❌ Очень важно отключить нажатия у слоя наложения OverlayView (короче у нас жест нажатия есть только в StarsView и когда по перх него накладывается слой OverlayView он не дает нажать и не отрабатывает .onTapGesture в StarsView . Поэтому отключаем у OverlayView возможность нажатия на слой наложения -> .allowsHitTesting(false) ->  (это проверка нажатия ,мы проверяем участвует ли этот вид в нажатии и ставим false что бы отключить возможность нажатия)
 
 ❌ (OverlayView.mask(StarsView)) САМОЕ ВАЖНОЕ В ЭТОМ КОДЕ, в OverlayView мы на звезды наложили слой обычного  Rectangle(примоугольника), когда мы добавели .mask(StarsView) этот Rectangle принимает порму объекта на который ты его наслаиваешь в нашем случае он принял форму желтых звездочек
 */

struct MaskOverlayBootcamp: View {
    
    @State var rating: Int = 0
    
    var body: some View {
        ZStack {
            StarsView.overlay(OverlayView.mask(StarsView))
        }
    }
    
    private var OverlayView: some View {
        GeometryReader { geometry in
            ZStack {
                Rectangle()
                    .foregroundStyle(.yellow)
                    .frame(width: CGFloat(rating) / 5 * geometry.size.width )
            }
        }
        .allowsHitTesting(false)
    }
    
    private var StarsView: some View {
        HStack {
            ForEach(1..<6) { index in
                Image(systemName: "star.fill")
                    .font(.largeTitle)
                    .foregroundStyle(Color.gray)
                    .onTapGesture {
                        withAnimation(.interactiveSpring) {
                            rating = index
                        }
                    }
                
            }
        }
    }
}

#Preview {
    MaskOverlayBootcamp()
}
