//
//  34.ScrollViewPaging.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 13.10.2025.
//

import SwiftUI

/*
  ✴️ Новые возможности и модификаторы у ScrollView
 
  ✅ @State private var scrollPosition: Int? = nil - Пременная хранения для кнопки рандомайзера ("Scroll to")(⚠️ переменная должна обязательно быть того же типа что и в методе ForEach(0..<20), так как у нас index является целочисленным типом(работает с целыми числами (0..<20)) то и пременная типа Int, далее добавляем .id ->
 
  ✅ .id(index) - идентификатор каждой ячейки, он нужен для рандомной прокрутки что бы рандомайзер перебирал разные индексы у index ⚠️ .id - Должен быть таково же типа что и пременная var scrollPosition далее добавляем .scrollPosition ->
 
  ✅ .scrollPosition(id: $scrollPosition, anchor: .center) -> Далее вызываем это модификатор и привязываем пременную $scrollPosition(она должна быть Хешируемая) -> далее привязываем точку к центру anchor: .center). Теперь можно рандомно прокручивать ячейки , прокрутка будет рванной поэтому добавляем модификатор анимации -> ➡️.animation(.smooth, value: scrollPosition)
 
  ✅ .scrollTransition - Вызываем и жмем энтер в контент вручную пишем content, в фазу пишем phase(⚠️ фаза отвечает за то где находится ячейка и находится ли ячейка в данный момент на экране)
      ➡️ У .scrollTransition есть внутриние настройки .scrollTransition - Это внутренеяя анимация
      ➡️ .threshold(.visible(0.6))) - это модификатор когда ячейка уходит или выходит за края экрана и ее видно на     (0.6) = 60% запускается анимация котрую мы указали в теле. Можно выставить любой порог хоть 10%.
      Далее пишем content, и к контенту применяем модификаторы:
      ➡️ .opacity(phase.isIdentity ? 1 : 0) - phase .isIdentity(рендер ячейки выполнин,тоесть она на экране) если фаза(ячейки)не на экране тогда убираем прозрачность на 100%(тоесть ячейка видна) ? 1 , в противном случае делаем ее прозрачной : 0(⚠️ Хочется отметить ? 1 убирает прозрачность,  : 0 дабавляет прозрачность. Работает как бы по обратной логике
      ➡️ .offset(y: phase.isIdentity ? 0 : -100) - делает смещение ячейки
      ❌ Также в тело .scrollTransition мы можем добавлять другие разные модификаторы: добавить размытие ,менять яркость ячеек или изменить цветовое оформление и многое другое!
 */
struct ScrollViewPagingBootcamp: View {
    
    @State private var scrollPosition: Int? = nil
   
    
    var body: some View {
        VStack {
            Button("Scroll to") {
                scrollPosition = (0..<20).randomElement()!
            }
        
        ScrollView(.horizontal) {
            HStack(spacing: 0) {
                ForEach(0..<20) { index in
                    Rectangle()
                        .frame(width: 100, height: 80)
                        .cornerRadius(10)
                        .overlay(
                            Text("\(index)").foregroundStyle(.white)
                        )
                        .frame(maxWidth: .infinity)
                        .padding(10)
                        .id(index)
                        .scrollTransition(.interactive.threshold(.visible(0.6))) { content, phase in
                            content
                                .opacity(phase.isIdentity ? 1 : 0)
                                .offset(y: phase.isIdentity ? 0 : -100)
                        }
                    //                        .containerRelativeFrame(.vertical, alignment: .center)
                   }
                }
            }
            .padding(.vertical, 100)
        }
        .ignoresSafeArea()
        .scrollTargetLayout()
        .scrollTargetBehavior(.paging)
        .scrollBounceBehavior(.basedOnSize)
        .scrollPosition(id: $scrollPosition, anchor: .center)
        .animation(.smooth, value: scrollPosition)
    }
    
/*
   ✴️ Это ScrollView по типу Тик-ток или Shorts в Ютубе
 
   ✅ .overlay(Text("\(index)") - Наложение накладывает белые цыфры поверх  Rectangle()
 
   ✅.scrollBounceBehavior(поведение отскока у ScrollView)
      ➡️ always - будет всегда отскаивать
      ➡️ automatic - ?
      ➡️ basedOnSize - зависит от размера ScrollView(если в ScrollView мало ячеек отскок не будет работать)
 
   ✅ .scrollTargetLayout() - Сначала вызываем это метод
      .scrollTargetBehavior(поведение нацеливания у ScrollView)
       ➡️ viewAligned - при прокрутке приостанавливается ближе к центру и выравнивает ячейки по верху и по низу
       ➡️ paging - постраничная прокрутка как Shorts в Ютубе, обычно используют с ячейкой на весь экран
 
   ✅ .containerRelativeFrame(рамка ячейки относительно оси) - мы задали вертикольное смахивание (.vertical, и точку оси ячейки у ScrollView задали по центру alignment: .center). Таким образом одно смахивание будет равно одной ячейке(как Shorts в Ютубе)
   ⚠️ .padding(.vertical, 10) - специально оставели отступ что бы визуально разделить ячейки, но реальном приложении он не нужен
 */
    
//    var body: some View {
//        ScrollView {
//            VStack(spacing: 0) {
//                ForEach(0..<10) { index in
//                    Rectangle()
//                       // .frame(width: 300, height: 300)
//                        .overlay(
//                            Text("\(index)").foregroundStyle(.white)
//                        )
//                        .frame(maxWidth: .infinity)
//                        .padding(.vertical, 10)
//                        .containerRelativeFrame(.vertical, alignment: .center)
//                }
//            }
//        }
//        .ignoresSafeArea()
//        .scrollTargetLayout()
//        .scrollTargetBehavior(.paging)
//        .scrollBounceBehavior(.basedOnSize)
//    }
        
}

#Preview {
    ScrollViewPagingBootcamp()
}
