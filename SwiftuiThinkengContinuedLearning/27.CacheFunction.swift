//
//  27.CacheFunction.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 08.10.2025.
//

import SwiftUI


    /*  MARK: УРОК ПРО Cache(кеш) ДОБАВЛЕНИЕ И УДАЛЕНИЕ НАННЫХ ИЗ НЕГО
      ❌ MARK: Функция Cache(кеш) нужна для того, что бы временно хранить данные в (кеше) и не сохранить их в Менеджере Данных на всегда. Если к примеру пользователь открыл приложение просмотрел фото и перешол на другой экран и через некоторое время решил вернуться на экран с фото кеш функция будет временно хранить это фото , что бы когда вернется пользователь снова не загружать это фото из интернета. Это улучшает производительность нашего приложения */
class CacheManger {
    
    static let instance = CacheManger() // Singlton ❌ В Синглтоне важно создать приватный init()
    private init() {
        
    }
    /*
    ❌ var imageCache: Это вычисляемое свойство так как мы открыли скобки, поэтому мы можем его настроить:
        ✅ cache.countLimit = 100 - Максимальное колличество файлов котрое можно будет загрузить
        ✅ cache.totalCostLimit = 100_000_000 - Максимальное колличество мегабит котрое можно будет загрузить
        ❌ Если мы добавим новый элемент котрый привысит лимит 100 элементов или 100мб, в этом случае приложение удалит старый элемент и примет в себя новый
     
    ✅  NSCache - (локальная Кеш переменная) - Когда создаем NSCache <Нам нужно явно указать в скобках какого типа объекты мы собираемся туда помещять>
    ✅ <NSString, UIImage> - (Ключь <NSString,)  (Тип данных UIImage>).  Это работает как словарь(ключь+значение)
     */
    var imageCache: NSCache<NSString, UIImage> =  {
        let cache = NSCache<NSString, UIImage>()
        cache.countLimit = 100
        cache.totalCostLimit = 100_000_000 // 100 мегабит
        return cache
    }()
    /*
     Функция добавляет элементы в словарь - imageCache: NSCache<NSString, UIImage>.  Тип элемнтов UIImage ,реальзуется через модификатор .setObject
     */
    func add(image: UIImage, name: String) -> String {
        imageCache.setObject(image, forKey: name as NSString)
        return "Added to cache"
    }
    /*
     Функция удаляет элементы из словаря imageCache: NSCache<NSString, UIImage>.  по ключу(name: String) ,реальзуется через модификатор .removeObject , далее предаем ключ от элемнта которы нужно удалить (forKey: name as NSString)
     */
    func remove(name: String) -> String {
        imageCache.removeObject(forKey: name as NSString)
        return "Removed from cache"
    }
    /*
     Функция для получения элементов из папки Кеш imageCache: NSCache<NSString, UIImage>.  Возврашаемый тип элемнтов UIImage?(он не обязательный на случай если мы не сможем его получить из кеша)  , поиск реальзуется по ключу через модификатор .setObject, ключь (name: String)
     */
    func get(name: String) -> UIImage? {
        return imageCache.object(forKey: name as NSString)
    }
}

class CacheFunctionViewModel: ObservableObject {
    /*
     ✅ let manager = CacheManger.instance - Ссылка на класс Синглтон CacheManger(менеджер кеша) -> через manager мы можем вызывать и исполльзовать функции котрые содержатся в классе Синглтоне(он как manager — объект, через который мы управляем кэшем)
     ✅  @Published var cachedImage: UIImage? = nil - пременная в котрую сохраняется изображение после того как попало в кеш, для того что бы можно было скачать его из кеша
     */
    @Published var startingImage: UIImage? = nil
    @Published var cachedImage: UIImage? = nil
    @Published var infoMessage: String = ""
    let imageName: String = "Steve-jobs"
    let manager = CacheManger.instance
    
    init() {
        getImageFromAssetsFolder()
    }
    
    /*
     В этой функции мы соеденяем публичную пременную @Published var startingImage: UIImage? = nil   к let imageName: String = "Steve-jobs" , таким образом значение UIImage с nil меняется на "Steve-jobs"
     */
    func getImageFromAssetsFolder() {
        startingImage = UIImage(named: imageName)
    }
    /*
     ✴️ guard let image = startingImage else { return } -
     ✅ Проверяет, есть ли изображение в переменной startingImage, так startingImage имеет не обязательный параметр UIImage? ,поэтому проверяем через guard полученно фото или нет
     ✅ Если startingImage равно nil, функция просто завершается (с помощью return).
     ✅ Если изображение есть, оно присваивается в локальную переменную image.
     
     ✴️ infoMessage = manager.add(image: image, name: imageName)
     ✅ image — изображение, которое мы только что проверили, если оно есть преедаем его в (image: image
     ✅ name: imageName — имя файла или ключ для сохранения изображения.
       
     */
    func saveToCache() {
        guard let image = startingImage else { return }
        infoMessage = manager.add(image: image, name: imageName)
    }
    /*
     ❌ Эта функция удаляет изображение из кэша по имени и сохраняет сообщение о результате в переменную infoMessage.
     ✴️ manager.remove(name: imageName)
     ✅ Вызывает метод remove(...) у объекта manager. для удаления объектов
     ✅ Передаёт туда имя изображения — (name: imageName) — по которому ранее это изображение сохранялось, затем находит его по этому имени(ключу) и удаляет его из кеша
     
     ✴️ infoMessage = ...
     ✅ Возвращаемое значение из функции remove(...) -> String)  записывается в переменную infoMessage.
     */
    func removeFromCache() {
        infoMessage = manager.remove(name: imageName)
    }
    /*
     ❌ Она пытается получить изображение из кэша по имени imageName. Если изображение найдено — сохраняет его в cachedImage
     
     ✴️ manager.get(name: imageName)
     ✅ Вызывается функция get(...) у объекта manager. (менеджер кеша в словаре)
     ✅ imageName — имя изображения, по которому ранее оно было добавлено в кэш.
     ✅ Ожидается, что manager.get(...) вернёт  NSImage?. , тоесть наш изображение imageName
     
     ✴️ if let returnedImage = ... { ... } else { ... }
     ✅ Если изображение было найдено: Оно сохраняется в переменную cachedImage
     ✅ infoMessage показывает, что изображение получено или не получено
     */
    func getFromCache() {
        if let returnedImage = manager.get(name: imageName) {
            cachedImage = returnedImage
            infoMessage = "Got image from Cache"
        } else {
            infoMessage = "Image not found in Cache"
        }
        
    }
}

struct CacheFunctionBootcamp: View {
    
    @StateObject var vm = CacheFunctionViewModel()
    /*
    ✅ vm.startingImage Является не обязательной публичной переменной UIImage? по этому реализуем через  if let image , и проверяем получаем ли мы изображение и если оно есть выполнится код и изображение image отоброзится
     */
    var body: some View {
        NavigationStack {
            VStack {
                if let image = vm.startingImage {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 200, height: 200)
                        .clipped()
                        .cornerRadius(10)
                }
                
                
                Text(vm.infoMessage)
                    .font(.headline)
                    .foregroundStyle(.purple)
                
                HStack {
                    Button {
                        vm.saveToCache()
                    } label: {
                        Text("Save to Cache")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .padding()
                            .background(.blue)
                            .cornerRadius(10)
                    }
                    
                    Button {
                        vm.removeFromCache()
                    } label: {
                        Text("Delete from Cache")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .padding()
                            .background(.red)
                            .cornerRadius(10)
                    }
                }
                
                Button {
                    vm.getFromCache()
                } label: {
                    Text("Get from Cache")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .padding()
                        .background(.green)
                        .cornerRadius(10)
                }
                
                if let image = vm.cachedImage {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 200, height: 200)
                        .clipped()
                        .cornerRadius(10)
                }
                
                Spacer()
            }
            .navigationTitle("Cache(кеш) Folder")
        }
    }
}

#Preview {
    CacheFunctionBootcamp()
}
