//
//  22.DownloadWithEscaping.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 26.09.2025.
//

import SwiftUI

// MARK: ❌ ЕСЛИ У ТЕБЯ ЕСТЬ JSON ДАННЫЕ , НО ТЫ НЕ ЗНАЕШЬ КАК СОЗДАТЬ СТРУКТУРУ , МОЖНО ИСПОЛЬЗОВАТЬ САЙТ КОНВЕКТОР https://app.quicktype.io/  ВСТАВЛЯЕШЬ В НЕГО JSON ДАННЫЕ И ОН КОНВЕРТИРУЕТ ИХ В СТРУКТУРУ ФОРМАТА Swift
// PostModel должа быть идентична данным что мы загружаем и интернета или с сервера данных(ЗАКОМЕНТИН ЭТУ СТРУКТУРУ ПОТОМУ ЧТО ПРИМЕНИЛ ЕЕ ЖЕ В СЛЕДУЮЩЕМ УРОКЕ 23 , ЧТО БЫ НЕ БЫЛО КОНФЛИКТА)
//struct PostModel: Identifiable, Codable {
//    let userId: Int
//    let id: Int
//    let title: String
//    let body: String
//}

class DownloadWithEscapingBootcampViewModel: ObservableObject {
    
    @Published var posts: [PostModel] = []
    
    init() {
        getPosts()
    }
    
    func getPosts() {
        /*
         В эту строку просто добавляем URL адрес (ссылка из строки поиска)
         */
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/posts") else { return }
        /*
         ✅ (fromURL: - это внешнее имя для функции downLoadData, а это ее параметр ->  url)
         ✅ Также нужно избегать сильных ссылок, аоэтому мы добавели в код [weak self] in self? слабую ссылку
         ✅ Если бы успешно полученны в func downLoadData и прошли guard ,затем мы выплняем декодировку этихданных
         ✅ { (returnedData) - это проверка действительно ли были возврашены данные и в условии пишем -> if let data = returnedData {  КАК ТОЛЬКО МЫ ПОЛУЧИМ ЭТИ ДАННЫЕ ПОСЛЕ ПРОВЕРКИ ЭТИХДАНЫХ В func downLoadData(), в теле мы выполним декадировку данных в асинхронно в основном потоке  { guard let newPosts = try? JSONDecoder().decode([PostModel].self, from: data)  else { return }
                      DispatchQueue.main.async { [weak self] in
                      self?.posts = newPosts
                      }
         
         */
        downLoadData(fromURL: url) { (returnedData) in
            if let data = returnedData {
                guard let newPosts = try? JSONDecoder().decode([PostModel].self, from: data)  else { return }
                DispatchQueue.main.async { [weak self] in
                    self?.posts = newPosts
                }
                } else {
                    print("No data returned.")
                }
            }
        }
            
        /*
         ❌ URLSession.shared.dataTask - автоматически обрабатывает запрос в фоновом потоке, тоесть это значит что запрос с асинхронным завершение поэтому мы добвляем @escaping (получается фоновый запрос асинхронен основному потоку)  ‼️ЭТО ПРИМЕНЯЛИ ВПЛОТЬ ДО 13 ВЕРСИИ IOS
         ✅(fromURL url: URL - Загружает любой URL, с любыми данными
        
         ✅ URLSession - это сессия выполняется неедленно , но возврат происходит только после того как она попадет в базу данных и вернется обратно, но при этом данные проходять декодировку JSONDecoder().decode👆 в основном асинхронном потоке и это вызывает конфликт поэтому что все работало ,нам нужно добавит (ускользающее) замыкание -> completionHandler: @escaping (_ _data: Data?) -> ())
         ✅ URLSession.shared.dataTask(with: url) - мы просто передаем url адрес с данными   { (data, response, error) - а это то кокие будут запросы на проверку данных
         ✅ Все что идет от слова guard и заканчивается return - является проверкой данных и насколько успешна загрузка данных
         ✅ completionHandler(nil) - вставели в провекрку данных затем, если будет ошибка обработчик вернет (nil)
         ✅ И после того как получим эти данные мы убедимся что данные data хорошие, и пройдем оператор guard. Мы вызовем обработчик завершения completionHandler и предадим ему данные (data)
         ✅ Обезательно внизу вызываем функцию .resume() , без нее функция проверки в func downLoadData не запустится
         
         */
    func downLoadData(fromURL url: URL, completionHandler: @escaping (_ _data: Data?) -> ()) {
        URLSession.shared.dataTask(with: url) { (data, response, error) in
            guard
                let data = data,
                error == nil,
                let response = response as? HTTPURLResponse,
                response.statusCode >= 200 && response.statusCode < 300 else {
                    print("Error downloading data.")
                    completionHandler(nil)
                    return
                }
            
            completionHandler(data)
            
        }.resume()
    }
    
}



struct DownloadWithEscapingBootcamp: View {
    
    @StateObject private var vm = DownloadWithEscapingBootcampViewModel()
    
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
    DownloadWithEscapingBootcamp()
}
