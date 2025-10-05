//
//  7.MultipleSheets.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 12.09.2025.
//

import SwiftUI

struct RandomModel: Identifiable {
    var id = UUID().uuidString
    var text: String
}


/*
 ✅ Цель: Показать разные листы по нажатию на разные кнопки
 Ты можешь сделать это двумя способами:
 
 ✅ Вариант 1: Использовать разные булевы флаги и несколько листов(подходит если у ты хочешь показать 2 или 3 разных листа), но если у тебя к примеру 20 схожих листов придется объявить 20  булевых перемнных, что очень усложнит код ,в этом случае можно использовать 2 вариант с ForEach
     @State private var showSheet1 = false
     @State private var showSheet2 = false
 
 ✅ Вариант 2 с ForEach: Если листы похожи и их много. Создаем модель RandomModel(она должна быть Identifiable,а значит в моделе обязательно должен быть var id = UUID().uuidString) -> В основной структуре MultipleSheetsBootcamp объявим состояния  @State var selectedModel: RandomModel? = nil -> Далее под VStack вызываем .sheet(item:content:) к привязываем нашу перменную состояния .sheet(item: $selectedModel) далее в ручную пишем model(и новая модель перенимает в себя все данные и далее мы передаем через эту model в NextScreen) in
     NextScreen(selectedModel: model)
 */
struct MultipleSheetsBootcamp: View {
    
    @State var selectedModel: RandomModel? = nil
   
    var body: some View {
        ScrollView {
            VStack(spacing: 20.0) {
                ForEach(0..<20) { index in
                    Button("Button \(index)") {
                        selectedModel = RandomModel(text: "\(index)")
                    }
                }
                
            }
            .sheet(item: $selectedModel) { model in
                NextScreen(selectedModel: model)
                    
            }
        }
        
    }
}

struct NextScreen: View {
    
  let selectedModel: RandomModel
    
    var body: some View {
        Text(selectedModel.text)
            .font(.largeTitle)
    }
}

#Preview {
    MultipleSheetsBootcamp()
}
