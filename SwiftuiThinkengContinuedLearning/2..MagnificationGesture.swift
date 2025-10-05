//
//  2..MagnificationGesture.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 10.09.2025.
//

import SwiftUI

/*
 MARK: MagnificationGesture() - Жест увеличения объекта(картинка или фигура)
 
 value(значение) - пищем в ручную
 
 ✅ У модификатора .gesture(MagnificationGesture() в теле есть два подмодификатора .onChanged и .onEnded, для них нужно CGFloat значение которое будет меняться и для этого мы создали CGFloat переменную currentAmount и lastAmount
 ❌ MARK: .scaleEffect(1 + currentAmount) - еденица в этих выражениях приравнена к 100% маштаба фото
 ❌ MARK: я понял две вещи 1).scaleEffect(1 + currentAmount) позволяет вывезти 100% фото на экран и отвечает за увеличеие фото 2).onChanged { currentAmount = value - 1 } без этого выражения не работает уменьшение маштаба фото соовецтвенно оно отвечает за уменьшение фото (НО КАК ЭТО ВСЕ РАБОТАЕТ ПОД КАПОТОМ Я НЕ ПОНИМИАЮ ПОКА)
 ❌ MARK: .onEnded { currentAmount = 0 } это выражение возврашает маштаб фото к изначальному в 100% ,после того как пользователь убрал пальцы(тоесть фото после увеличения или уменьшения возврашается к изначальному виду как в инстограмм)
 */

struct MagnificationGestureBootcamp: View {
    
    //currentAmount и lastAmount это переменные для того что бы мы могли менять деапазон размера фото и он сейчас равен нулю, а далее в .scaleEffect(1 + currentAmount) мы прибавляем к нему еденицу -> тоесть приравниваем ему 100% размера фото!
    @State var currentAmount: CGFloat = 0
    @State var lastAmount: CGFloat = 0
    
    var body: some View {
        VStack(spacing: 10.0) {
            HStack {
                Circle().frame(width: 40, height: 40)
                Text("Иван Иванов")
                Spacer()
                Image(systemName: "ellipsis")
            }
            .padding(.horizontal)
            Image("Halloween")
                .resizable()
                .scaledToFit()
                .scaleEffect(1 + currentAmount)
                .gesture(MagnificationGesture()
                    .onChanged { value in
                        currentAmount = value - 1
                    }
                    .onEnded{ value in
                        withAnimation(.spring()) {
                            currentAmount = 0
                        }
                       
                    }
                )
            HStack{
                Image(systemName: "heart.fill")
                Image(systemName: "text.bubble.fill")
                Spacer()
            }
            .padding(.horizontal)
            .font(.headline)
            Text("Тут можно вставить комментарий к фото!")
                .font(.title3)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)

        
               
                 
        }
    }
}
// ✅ Пример кода в низу закомеченный родойдет например для карты -> при увеличении или уменьшении остается в том маштабе в котором ты убрал пальцы и не возвращается в исходное положение( а пример кода выше ⬆️ там картинка растягивается но возврашается в исходное положение атоматически как только ты убрал пальцы)
//        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
//            .font(.title)
//            .padding(40)
//            .background(Color.red.cornerRadius(10))
//            .scaleEffect(1 + currentAmount + lastAmount)
//            .gesture(MagnificationGesture()
//                .onChanged { value in
//                currentAmount = value - 1
//            }
//                .onEnded{ value in
//                    lastAmount += currentAmount
//                    currentAmount = 0
//                }
//            
//            )
//    }
//}

#Preview {
    MagnificationGestureBootcamp()
}
