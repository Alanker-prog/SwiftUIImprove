//
//  12.Hashable.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 19.09.2025.
//

import SwiftUI

/*✅ Вариант с моделью работает протокол Identifiable(уникальный рандомный id , через водель создаем  экземпляры и далее через цыкл ForEach прогоняем модель
 ✴️ Предпочтительно использовать этот вариант Identifiable
 */

struct MyCustomModel: Identifiable {
    let id = UUID().uuidString
    let title: String
}

struct HashableBootcampWithModel:  View {
    
    let dataOne: [MyCustomModel] = [
        MyCustomModel(title: "One"),
        MyCustomModel(title: "Two"),
        MyCustomModel(title: "Three"),
        MyCustomModel(title: "Four"),
        MyCustomModel(title: "Five")
    ]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 30.0) {
                Text("Вариант с моделью")
                    .font(.title)
                ForEach(dataOne) { item in
                    Text(item.title)
                        .padding(.top)
                        .font(.headline)
                }
            }
            
        }
       
    }

}


/*
 ✅ Вариант c Hashable ,[String] - Стринга по умолчанию соотвецтвует протоколу Hashable, тоест каждый элимент в стринговом массиве атоматически имеет ХЕШ значение (по сути ХЕШ это угикальный id) и мы можем работать с такими структурами через  id: \.self
 ✴️ Также в модели можно использлвать протокол Hashable (как это реализовать смотри в видео),но я рекомендую использовать протокол Identifiable он более уневерсальный
 */
struct HashableBootcamp: View {
    
    let data:  [String] = ["One", "Two", "Three ", "Four", "Five"]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 40.0) {
                Text("Вариант c Hashable")
                    .font(.title)
                ForEach(data, id: \.self) { item in
                    Text(item)
                        .font(.headline)
                }
            }
        }
       
    }
}

#Preview {
    Group {
        HashableBootcampWithModel()
        Divider()
        HashableBootcamp()
    }
}
