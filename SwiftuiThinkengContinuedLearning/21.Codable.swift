//
//  21.Codable.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 25.09.2025.
//

import SwiftUI

/*
 В этом уроке мы сначала в ручную кодировали данные из JSON формата в формат понятный для Swift с помошью протокола Decodable и декодировали с помощью Encodable(это обратный прцесс) ,для всего этого нужно в ручную писать enum,init,func encode.        ❌ А можно использовать протокол Codable он включает в себя Decodable и Encodable и делает эту работу атоматически ,поэтому мы закоментировали все enum,init,func encode ,Прописали протокол Codable но все продолжело работать без кучи лишнего кода.    Просто суть этого урока показать что происходит под капотом 
 */
struct CustomerModel: Identifiable, Codable {
    var id: String
    var name: String
    var coins: Int
    var isPremium: Bool
    
//    enum CodingKeys: String, CodingKey {
//        case id, name, coins, isPremium
//    }
//    
//    init(id: String, name: String, coins: Int, isPremium: Bool) {
//        self.id = id
//        self.name = name
//        self.coins = coins
//        self.isPremium = isPremium
//    }
//    
//    init(from decoder: Decoder) throws {
//        let container = try decoder.container(keyedBy: CodingKeys.self)
//        self.id = try container.decode(String.self, forKey: .id)
//        self.name = try container.decode(String.self, forKey: .name)
//        self.coins = try container.decode(Int.self, forKey: .coins)
//        self.isPremium = try container.decode(Bool.self, forKey: .isPremium )
//    }
//    
//    func encode(to encoder: Encoder) throws {
//        var container = encoder.container(keyedBy: CodingKeys.self)
//        try container.encode(id, forKey: .id)
//        try container.encode(name, forKey: .name)
//        try container.encode(coins, forKey: .coins)
//        try container.encode(isPremium, forKey: .isPremium)
//    }
    
}


class CodableViewModel: ObservableObject {
    
    @Published var customer: CustomerModel? = nil
    
    init() {
        getData()
    }
    
    func getData() {
        guard let data = getJSONData() else { return }
        self.customer = try? JSONDecoder().decode(CustomerModel.self, from: data)
        
        
//        do {
//            self.customer = try JSONDecoder().decode(CustomerModel.self, from: data)
//        } catch let error {
//            print ("Error decoding: \(error.localizedDescription)")
//        }
    }
    
    func getJSONData() -> Data? {
        
        let customer = CustomerModel(id: "2222", name: "Миша", coins: 300, isPremium:false)
        let jsonData = try? JSONEncoder().encode(customer)
        
//        let dictioanary: [String:Any] = [
//            "id" : "12345",
//            "name" : "Алан",
//            "coins" : 1000,
//            "isPremium" : true
//        ]
//        
//        let jsonData = try? JSONSerialization.data(withJSONObject: dictioanary, options: [])
        return jsonData
    }
    
}

struct CodableBootcamp: View {
    
    @StateObject var vm = CodableViewModel()
    
    var body: some View {
        VStack(spacing: 20) {
            if let customer = vm.customer {
                Text(customer.id)
                Text(customer.name)
                Text("\(customer.coins)")
                Text(customer.isPremium.description)
            }
        }
        
    }
}

#Preview {
    CodableBootcamp()
}
