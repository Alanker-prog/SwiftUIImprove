//
//  18.WeakSelf.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 24.09.2025.
//

import SwiftUI

struct WeakSelfBootcamp: View {
    
    @AppStorage("count") var count: Int?
    
    init() {
        count = 0
    }
    
    var body: some View {
        NavigationStack {
            NavigationLink("Navigate") {
                WeakSelfSecondScreen()
                    
            }
            .navigationTitle("Screen 1")
        }
        .overlay(alignment: .topTrailing) {
            Text("\(count ?? 0)")
                .font(.largeTitle)
                .padding()
                .background(Color.green.cornerRadius(10))
        }
    }
}

struct WeakSelfSecondScreen: View {
    
   @StateObject var vm = WeakSelfSecondScreenViewModel()
    
    var body: some View {
        VStack {
            Text("SECOND VIEW")
                .font(.largeTitle)
                .foregroundStyle(.red)
            
            if let data = vm.data {
                Text(data)
            }
        }
    }
}
    
class WeakSelfSecondScreenViewModel: ObservableObject {
    
    @Published var data: String? = nil
    
    init() {
        print("INITIALIZE NOW")
        let currentCount = UserDefaults.standard.integer(forKey: "count")
        UserDefaults.standard.set(currentCount + 1, forKey: "count")
        getData()
    }
    
    deinit {
        print("DEINITIALIZE NOW")
        let currentCount = UserDefaults.standard.integer(forKey: "count")
        UserDefaults.standard.set(currentCount - 1, forKey: "count")
    }
    
    
    // MARK: ❌ Когда мы вызываем загрузку данных из интернета в деспечерской очереди DispatchQueue, что бы все работало нам необходимо создать сильную ссылку на класс с помощью self.data. Но сильная сылка не не дает деинициализировать это экран, когда пользователь перешол на другой экран ,это экран с сильной сылкой продолжает работать закулисами и нагружает память и процессор и приложение начнет тормозить! Что бы этого избежать нужно добавить слабую ссылку [weak self] in и в селф указать вопросительный знак  self?.data 
    func getData() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 500) { [weak self] in
            self?.data = "NEW DATA!"
        }
        
    }
}

#Preview {
    WeakSelfBootcamp()
}
