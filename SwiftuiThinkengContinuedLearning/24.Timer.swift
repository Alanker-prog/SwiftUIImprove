//
//  24.Timer.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 01.10.2025.
//

import SwiftUI

struct TimerBootcamp: View {
    
    // Current Time(текушяя дата и время)
    /*
    @State var currentData: Date = Date()
    var dateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .medium
        return formatter
    }
    */
    
    // Countdown(обратный отсчет)
    /*
    @State var count: Int = 10
    @State var finishedText: String? = nil
    В код нужно вставить:
     Text(finishedText ?? "\(count)")
     
     .onReceive(timer, perform: { _ in
         if count <= 1 {
             finishedText = "wow"
         } else {
             count -= 1
         }
     })
     */
    
    // Countdown to date(обратный отсчет по дате)
    /*
    @State var timeRemaining: String = ""
    let futereDate: Date = Calendar.current.date(byAdding: .day, value: 1, to: Date()) ?? Date()
    
    func updateTimeRemaining() {
        let remaining = Calendar.current.dateComponents([.hour, .minute, .second], from: Date(), to: futereDate)
        let hour = remaining.hour ?? 0
        let minute = remaining.minute ?? 0
        let second = remaining.second ?? 0
        timeRemaining = " \(hour):\(minute):\(second)"
    }
     Что нужно будет изменить в коде:
     Text(timeRemaining)
     
     }
     .onReceive(timer, perform: { _ in
         updateTimeRemaining()
     })
    */
    
    // Animation counter(анимация загрузки)
    /*
    @State var count: Int = 0
     
     Что нужно вставить в код:
     HStack {
         Circle()
             .offset(y: count == 1 ? -10 : 0)
         Circle()
             .offset(y: count == 2 ? -10 : 0)
         Circle()
             .offset(y: count == 3 ? -10 : 0)
     }
     .frame(width: 150)
     .foregroundStyle(.white)
 }
 .onReceive(timer, perform: { _ in
     withAnimation(.easeInOut(duration: 0.5)) {
         count = count == 3 ? 0 : count + 1
     }
 })
     */
    
    /*
     В реальном приложении мы не будем использовать много Rectangle() , а создадим свой вид и прогоним его через цикл ForEach. Rectangle()  мы использовали что бы быстро показать как это работает
     
     ❌let timer = Timer.publish(every: 4.0, on: .main, in: .common).autoconnect() - Этот публикуемый таймер -> Timer.publish(every: 4.0, публикует значения каждые 4 секунды(мажем вставить любое значение).  И далее мы вызываем .onReceive и кадый раз когда Timer.publish что то публикует .onReceive отрабатывает(в нашем случае каждые 4 секунды), а условия что будет происходить каждые 4 секунды мы прописываем в теле .onReceive ->
     
     .onReceive(timer, perform: { _ in
         withAnimation(.default) {
             count = count == 5 ? 1 : count + 1
     }
 })

    ✅ count = count == 5 ? 1 : count + 1  //Расшифровываю если /count == 5/ когда count равен пяти он переходит на еденицу /? 1/ и когда он переходит на еденицу далее, ставим условие  /: count + 1/ Получается когда он перходит на единицу он всегда добавляет плюс один ,пока не доходит до пятерки, а далее по кругу когда count равен  пяти, пятерка опять сбрасывает на еденицу
     */

    let timer = Timer.publish(every: 4.0, on: .main, in: .common).autoconnect()
    @State var count: Int = 1
    
    var body: some View {
        ZStack {
            RadialGradient(
                colors: [Color(#colorLiteral(red: 0.3647058904, green: 0.06666667014, blue: 0.9686274529, alpha: 1)), Color(#colorLiteral(red: 0.1215686277, green: 0.01176470611, blue: 0.4235294163, alpha: 1))],
                center: .center,
                startRadius: 5,
                endRadius: 500)
            .ignoresSafeArea()
    
            TabView(selection: $count, content: {
                Rectangle()
                    .foregroundStyle(.red)
                    .tag(1)
                Rectangle()
                    .foregroundStyle(.blue)
                    .tag(2)
                Rectangle()
                    .foregroundStyle(.green)
                    .tag(3)
                Rectangle()
                    .foregroundStyle(.orange)
                    .tag(4)
                Rectangle()
                    .foregroundStyle(.pink)
                    .tag(5)
            })
            .frame(height: 250)
            .tabViewStyle(PageTabViewStyle())
        }
        .onReceive(timer, perform: { _ in
            withAnimation(.default) {
                count = count == 5 ? 1 : count + 1
            }
        })
        
    }
}

#Preview {
    TimerBootcamp()
}
