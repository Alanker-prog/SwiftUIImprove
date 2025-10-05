//
//  23DownloadWithCombine.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 29.09.2025.
//

import SwiftUI
import Combine

// MARK: ❌ КОМБАИН УДЕН ТЕМ ЧТО ЕСЛИ ДАННЫЕ НА(URL АДРЕСЕ)  БАЗЕ ДАННЫХ ИЗМЕНЯТСЯ, ОНИ ТАКЖЕ АВТОМАТИЧЕСКИ ПОДГРУЗЯТСЯ ОБНОВЯТСЯ У НАС В ПИЛОЖЕНИИ

struct PostModel: Identifiable, Codable {
    let userId: Int
    let id: Int
    let title: String
    let body: String
}

class DownloadWithCombineViewModel: ObservableObject {
    
    @Published var posts: [PostModel] = []
    var cancellables: Set<AnyCancellable> = []
    
    init() {
        getPoust()
    }

    func getPoust() {
        
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/posts") else { return }
        /*
         ЗАГРУЗКА ДАННЫХ С ПОМОШЬЮ Combine:
         ✅ dataTaskPublisher - обновляет данные с теченеем времени(подгружает новые данные)
         ✅ .subscribe - передаем загрузку данных в фотновый поток. Нам не нужно это явно делать так как URLSession(юрэл сессия) итак делает это по умолчанию, но иногда это может пригодиться(но в нашем примере можно и не писать эту строку кода она тут просто для наглядности )
         ✅ .receive - Мы преводи получение данных в основной поток. Если мы получаем новые данные значит итерефейс обновляется,а обновление UI разрешенно только из основного потока, поэтому в этой строке преходим на основной поток
         ✅ tryMap — это оператор Combine(для реактивного програмирования), который работает с потоками значений (Publisher). Он похож на обычный map, но позволяет генерировать ошибки в замыкании, которое вы передаёте внутрь.
         .tryMap { (data, response) -> Data in  // задаем параметры на запрос данных и ответ -> при создании будет большая буква "Т" там нужно будет указать тип предоваемых данных, в нашем случае это  -> Data in
             guard
         ❌ Поместили .tryMap в отдельную функцию handleOutput,принцип похож но вызовы совершаем через output
         
                 let response = response as? HTTPURLResponse,  // это запрос на проверку данных что они соотвецтвуют HTTP
                 response.statusCode >= 200 && response.statusCode < 300 else {  // проверка силы сигнала
                 throw URLError(.badServerResponse)    // при ошибки,выбрасывает сообщение какого типа ошибка
             }
             return data      // если ошибки нет , возврвшвем данные
          }
         ✅  .decode(type: [PostModel].self, decoder: JSONDecoder())  // После получение данных нам нужно их проверить поэтому мы их декодируем что бы убедиться что это действительно массив двнных
         ✅ .sink(синхронизация) - По сути берет полученные данные и спользует их в нашем приложении , (completion) - если для ошибок , в реальном приложении мы бы добавели логику для обработки ошибок в место простого print ,receiveValue: - использует данные если все хорошо и ошибок нет
         ✅ .store  - Это как подписка если мы не хотим больше получать данные мы можем это отменить , так информацию о подписке нужно хранить в переменной , для этого мы создали var cancellables. И для того что это работало нужно импортировать фреймворк Combine
         */
        URLSession.shared.dataTaskPublisher(for: url)
            .subscribe(on: DispatchQueue.global(qos: .background))
            .receive(on: DispatchQueue.main)
            .tryMap(handleOutput)
            .decode(type: [PostModel].self, decoder: JSONDecoder())
            .sink { (completion) in
                print("COMPLETION: \(completion)")
            } receiveValue: { [weak self] (returnedPosts) in
                self?.posts = returnedPosts
            }
            .store(in: &cancellables)


    }
    
    func handleOutput(output: URLSession.DataTaskPublisher.Output) throws -> Data {
        guard
            let response = output.response as? HTTPURLResponse,
            response.statusCode >= 200 && response.statusCode < 300 else {
            throw URLError(.badServerResponse)
        }
        return output.data
    }
}


struct DownloadWithCombine: View {
    
    @StateObject private var vm = DownloadWithCombineViewModel()
    
    var body: some View {
        List {
            ForEach(vm.posts) { post in
                VStack(alignment: .leading) {
                    Text(post.title)
                        .font(.headline)
                    Text(post.body)
                        .foregroundStyle(.gray)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
    }
}

#Preview {
    DownloadWithCombine()
}
