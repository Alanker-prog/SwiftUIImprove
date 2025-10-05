//
//  19.Typealias.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 24.09.2025.
//

import SwiftUI

struct MovieModel {
    let title: String
    let director: String
    let rating: Int
}

/*
 MARK: Иногда нужно создать схожую модель с уже существующей моделью и что бы не прописывать новую структуру с такимиже данными, можно использовать typealias для копирования уже сушествующей модели и изменить ей имя, а данные будут полностью схожими. Пишем typealias -> далее пишем НОВОЕ название подструктуры в нашем случае TVModel -> и далее пишем название ОРИГИНАЛЬНОЙ структуры(модели) с котрой берем вводные данные MovieModel
 
 MARK: После чего мы в основной структуре можем инициализировать MovieModel и TVModel, ❌ иногда это бывает полезно что бы не переписывать много кода
 */
typealias TVModel = MovieModel



struct TypealiasBootcamp: View {
   
    @State var items: MovieModel = MovieModel(title: "Hello",director: "Max", rating: 10)
    @State var itemsTwo: TVModel = TVModel(title: "Show", director: "Jimmy Falon", rating: 8)
                                              
    
    var body: some View {
        VStack {
            Text("\(items.title)")
            Text("\(items.director)")
            Text("rating:\(items.rating)")
        }
        Divider()
        VStack {
            Text("\(itemsTwo.title)")
            Text("\(itemsTwo.director)")
            Text("rating:\(itemsTwo.rating)")
        }
        
    }
}

#Preview {
    TypealiasBootcamp()
}
