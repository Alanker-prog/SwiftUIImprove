//
//  17.BackgroundThreads.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 23.09.2025.
//

import SwiftUI

class BackgroundThreadViewModel: ObservableObject {
    
    @Published var dataArrey: [String] = []
    
    /*
     ✅ Проверку можно выполнить через print под вызванной очердью потока и проверить куда утекают данные, результаты отображаются в кансоли!
     
     Thread.isMainThread - это проверка на основной поток, если данные загружаются в основном потоке будет значение true , в противном случае false
     Thread.current - отображает в каком потоке (показвает номер потока) происходит работа
     */
    func fetchData() {
        // Переводим загрузку данных в фоновые потоки
        DispatchQueue.global(qos: .background).async {
            let newData = self.donloudData()
            print("CHEC 1: \(Thread.isMainThread)")
            print("CHEC 1: \(Thread.current)")
            
            // После того как данные загрузились в фон. потоке -> возврашаем данные в основной поток
            DispatchQueue.main.async {
                self.dataArrey = newData
                print("CHEC 2: \(Thread.isMainThread)")
                print("CHEC 2: \(Thread.current)")
            }
        }
    }
    
    private func donloudData() -> [String] {
        var data: [String] = []
        for x in 0..<100 {
            data.append("\(x)")
            print(data)
        }
        return data
    }
}


struct BackgroundThreadBootcamp: View {
    
    @StateObject private var vm = BackgroundThreadViewModel()
    
    
    var body: some View {
        ScrollView {
            LazyVStack {
                Text("LOAD DATA")
                    .font(.largeTitle)
                    .fontWeight(.semibold)
                    .onTapGesture {
                        vm.fetchData()
                    }
                
                
                ForEach(vm.dataArrey, id: \.self) { item in
                    Text(item)
                        .font(.headline)
                        .foregroundStyle(.red)
                }
            }
        }
        
    }
}

#Preview {
    BackgroundThreadBootcamp()
}
