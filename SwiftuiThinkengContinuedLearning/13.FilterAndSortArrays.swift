//
//  13.FilterAndSortArrays.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 19.09.2025.
//

import SwiftUI

struct UserModel: Identifiable {
    let id = UUID().uuidString
    var name: String
    var coins: Int
    var isActive: Bool
}

/*
 В классе три массива для каждого случая (сортировка,фильтраия, )
 */
class ArreyModificationViewModel: ObservableObject {
    @Published var dataArrey: [UserModel] = []
    @Published var filteredArrey: [UserModel] = []
    @Published var mapdArrey: [String] = []
    
    init() {
        getUsers()
        updateFilterdArray()
    }
    
    func updateFilterdArray() {
        
        
        // Сортировки в массиве
        // $0 позволяет писать сокрашенный вариант это как диапазон от $0 до $1 и далее можешь применять между ними >  <  ! + =  != , для нужного результата
         filteredArrey = dataArrey.sorted { $0.coins > $1.coins }
         
        
        // Фильтрация в массиве
        /*
         
        filteredDataArrey = dataArrey.filter({ $0.isActive })
         
        // return user.coins > 50    // отбразятся все user у кого больше 50 coins
         
        // return !user.isActive     // отбразятся все user кто не isActive
         
        // return user.name.contains("i") // отбразятся все user у каго есть буеква i(учитывайя регистр)
         */
        
        // .map преобразовывает массив другой тип данных
        /*
         ✴️ ДЛЯ ЧЕГО ЭТО НУЖНО!? -> если я хочу отобразить на экране не всю модель а отдельно name(имена) это делается через .map 
         ✴️ Для обоих вариантов в цыкле ForEach неоходимо использовать через self\.id так как используем name а у нас в модели  var name: String это стринга, а стринга не соотвецтвует Identifiable по этому нам нужно в цыкле ForEach использовать self\.id
         
         // ✅ Мы берем mapdArrey приравниваем к dataArrey и через .map выбираем из нашей модели нужную нам переменную с отдельным типом данных(в этом случае name: String)
         mapdArrey = dataArrey.map({ $0.name })
         
         // Этот вариант если в модели есть необязательный параметр например -> ( var name: String? )
         // Имена со значением nil просто будут игнорироваться и не отобразятся
         mapdArrey = dataArrey.compactMap({ $0.name })
         }
         */
    }
        func getUsers() {
            let user1 = UserModel(name: "John", coins: 100, isActive: true)
            let user2 = UserModel(name: "Mary", coins: 50, isActive: false)
            let user3 = UserModel(name: "Alex", coins: 200, isActive: true)
            let user4 = UserModel(name: "Bob", coins: 150, isActive: false)
            let user5 = UserModel(name: "Kixx", coins: 75, isActive: true)
            let user6 = UserModel(name: "Bill", coins: 32, isActive: false)
            let user7 = UserModel(name: "Kate", coins: 0, isActive: true)
            let user8 = UserModel(name: "Megan", coins: 64, isActive: false)
            let user9 = UserModel(name: "Djudy", coins: 83, isActive: true)
            let user10 = UserModel(name: "Adam", coins: 123, isActive: false)
            self.dataArrey.append(contentsOf: [user1,user2,user3,user4,user5,user6,user7,user8,user9,user10])
        }
    
    
}
struct FilterAndSortArraysBootcamp: View {
    
    @StateObject var vm = ArreyModificationViewModel()
    
    var body: some View {
        ScrollView {
            VStack(spacing: 10.0) {
                ForEach(vm.filteredArrey) { user in
                    VStack(alignment: .leading) {
                        Text(user.name)
                            .font(.headline)
                        HStack{
                            Text("Coins \(user.coins)")
                            Spacer()
                            if user.isActive {
                                Image(systemName: "figure.volleyball.circle.fill")
                                    .font(.title)
                                    
                                    
                            }
                        }
                    }
                    .foregroundStyle(Color.white)
                    .padding()
                    .background(Color.green.cornerRadius(10))
                    .padding(.horizontal)
                    
                        
                    }
                }
            }
        }
       
    }


#Preview {
    FilterAndSortArraysBootcamp()
}
