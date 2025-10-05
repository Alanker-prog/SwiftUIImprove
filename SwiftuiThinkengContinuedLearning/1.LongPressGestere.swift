//
//  1.LongPressGestere.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 13.08.2025.
//

import SwiftUI

struct LongPressGestereBootcamp: View {
    
    @State var isSuccess: Bool = false
    @State var isComplite: Bool = false
   
    
    var body: some View {
        VStack {
            Rectangle()
                .fill(isSuccess ? Color.green : Color.blue)
                .frame(maxWidth: isComplite ? .infinity : 0)
                .frame(height: 55)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.gray)
            /*
             Используем кнопку с долгим нажатием .onLongPressGesture
             minimumDuration: это как долго нужно жать на кнопку что бы она отработала
             maximumDistance: это расстояние вокруг кнопки в писелях, мы выставили 50 пикселей, теперь по окружности кнопки в 50 пикселей можно нажать рядом с кнопкой и она отработает
             pressing:(это экшен нажатия) { isPressing in (это назначяемое имя только для нажатия этой кнопки, можем написать любое слово(имя) какое хотим.)
             ❌САМ pressing: ОТРАБАТЫВАЕТ ДВА ДЕЙСТВИЯ. ПЕРВОЕ КОГДА МЫ НАЖИМАЕМ , А ВТОРОЕ ДЕЙСТВИЕ КОГДА МЫ ОТПУСКАЕМ КНОПКУ, И НА ОБА ДЕЙСТВИЯ МЫ МОЖЕМ НАЗНАЧИТЬ УКАЗАНИЯ МЫ ЭТО РЕАЛИЗОВАЛИ ЧЕРЕЗ ВЕТВЛЕНИЕ if(назначили что будет присходить при нажатии), и else(в ветке else условия что будет просходить если мы отпускаем кнопку)
             В ветке if мы пременили анимацию с задержкой (duration: 1.0) и она должна быть синхронизированна с параметром задержки самой кнопки что мы указали выше minimumDuration: 1.0 ,в замыкании if указали isComplite = true, что означает что пока мы жмем на кнопку isComplite он равен true и срабатывает анимация и отрабатывает рамка .frame(maxWidth: isComplite ? .infinity : 0)
             */
            HStack {
                Text("ClICK HERE")
                    .foregroundStyle(.blue)
                    .padding()
                    .background(.black)
                    .cornerRadius(15)
                    .onLongPressGesture(
                        minimumDuration: 1.0,
                        maximumDistance: 50 ,
                        pressing: { isPressing in
                            if isPressing {
                                withAnimation(.easeInOut(duration: 1.0)) {
                                    isComplite = true
                                }
                            } else {
                                DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                                    if !isSuccess {
                                        withAnimation(.easeInOut) {
                                            isComplite = false
                                        }
                                    }
                                }
                            }
                        }, perform: {
                            withAnimation(.easeInOut) {
                                isSuccess = true
                            }
                        }
                        
            )
                
                Text("RESET")
                    .foregroundStyle(.blue)
                    .padding()
                    .background(.black)
                    .cornerRadius(15)
                    .onTapGesture {
                        isComplite = false
                        isSuccess = false
                    }
                
            }
                
        }
        
        
        
//       Text(isComplite ? "Complited" : "NOT COMPLITED")
//          .padding()
//          .padding(.horizontal)
//          .background(isComplite ? Color(.green) : Color(.gray))           .cornerRadius(15)
////          .onTapGesture {
////              isComplite.toggle()
////          }
//          .onLongPressGesture(minimumDuration: 2, maximumDistance: 50) {
//              isComplite.toggle()
//          }
    }
}

#Preview {
    LongPressGestereBootcamp()
}
