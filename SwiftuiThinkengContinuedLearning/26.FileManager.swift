//
//  26.FileManager.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 03.10.2025.
//

import SwiftUI
 
// MARK: ❌ FileManager - файловый менеджер работает как поисковик по внутриним папкам (технически файловый менеджер не явлеетя компонентом SwiftUI)
// MARK: ❌ Данные в файловом менеджере остаются на всегда на устройстве, по этому важно создавать функции не только добавляющие файлы ,но и функции для удаления файлов 
/*
 ✅ Этот класс создан отдельно для работы с файловым менеджерои и он Синглтон Синглтон (Singleton) — это паттерн проектирования, который гарантирует, что у класса есть только один экземпляр и предоставляет глобальную точку доступа к этому экземпляру.
 В Swift и SwiftUI синглтон часто используется для хранения общих данных или управления общими ресурсами (например, сетевыми запросами, хранилищем настроек, аналитикой и т.д.).
 ❌ .first? так как папка с файлами предостовляется как массив с данными, а нам все данные не нужны мы пишем .first? что бы получить доступ сразу к первому нашему элементу
 */
class LocalFileManager {
    
    static let instance = LocalFileManager()
    let folderName = "MyApp_Images"
    
    init() {
        createFolderIfNeeded()
    }
    
    func createFolderIfNeeded() {
        guard
            let path = FileManager
                .default
                .urls(for: .cachesDirectory, in: .userDomainMask)
                .first?
                .appendingPathComponent(folderName)
                .path else {
            return
        }
            if !FileManager.default.fileExists(atPath: path) {
                do {
                    try FileManager.default.createDirectory(atPath: path, withIntermediateDirectories: true, attributes: nil)
                    print("Successfuly creating folder.")
                } catch let error {
                    print("Error creating folder. \(error)")
                }
            }
    }
    
    func deleteFolder() {
        guard
            let path = FileManager
                .default
                .urls(for: .cachesDirectory, in: .userDomainMask)
                .first?
                .appendingPathComponent(folderName)
                .path else {
            return
        }
        
        do {
            try FileManager.default.removeItem(atPath: path)
             print("Success deleting folder.")
        } catch let error {
            print ("Error deleting folder. \(error)")
        }
    }
    
    /*
     
     ❌ Очень важный момент func saveImage возврвшает стрингу -> String , это значит что в блоке  do { если данные запишутся функция вернет  return "Seccsess saving!" , а если нет вернет return "Error saving: \(error)" . Это и есть возврвт стрингового значения.
     ❌ Далее мы получаем эти значения в class FileManagerViewModel: ObservableObject, и записываем их в публичную стринговую пременную infoMessege , и так как она публичноя мы передаем и распечатываем эти поученный возврат(return) в основной структуре struct FileManagerBootcamp через  Text(vm.infoMessege)
     
     ✅ guard проверяет обе строки если фото и путь к нему существуют функция выполнится, а если не получилось получить data или path — выходит из функции с сообщением "Error getting data."
     
     ✅ let data = image.jpegData(compressionQuality: 1.0), -  Преобразует UIImage в Data в формате JPEG. (если фото в png формате указываем image.pngData.)
        (compressionQuality: 1.0) - изменяет сжатие файла ,где 1.0 сто процентов от качества файла фото
     ✅ let path = getPathForImage(name: name) - Получает URL, по которому нужно сохранить изображение.
     
     ✅ Если guard проверка успешно пройдена ,выполнится условия в блоке  do {
     ✅ try data.write(to: path) - Пытается записать файл по указанному пути, если всё успешно создаётся файл .jpg в указанной папке
     ✅ print(path) - Выводит путь в консоль — удобно для отладки, чтобы убедиться, куда именно сохраняется файл
     */
    func saveImage(image: UIImage, name: String) -> String {
        guard
            let data = image.jpegData(compressionQuality: 1.0),
            let path = getPathForImage(name: name) else {
            return("Error getting data.")
        }
        
        do {
            try data.write(to: path)
            print(path)
            return "Seccsess saving!"
        } catch let error {
            return "Error saving: \(error)"
        }
    }
    /*
       ❌ Функция для получения данных их Файлового Менеджера
       ✅ func getImage(name: String) -> UIImage?  - Функция возврашает -> UIImage?  и делаем его не обязательным на случай ошибки
       ✅ let path = getPathForImage(name: name)?.path, - указываем путь и передаем имя файла
       ✅ FileManager.default.fileExists(atPath: path) - проверяем что файл сушествует по этому пути , если нет рапечатается ошибка и вернем nil
       ✅ return UIImage(contentsOfFile: path) - если нет ошибок вернем UIImage (contentsOfFile: содержимое файла path) путь по которому мы идем
     */
    func getImage(name: String) -> UIImage? {
        guard
            let path = getPathForImage(name: name)?.path,
            FileManager.default.fileExists(atPath: path) else {
            print("Error Getting data.")
            return nil
        }
        
        return UIImage(contentsOfFile: path)
    }
    
    func deleteImage(name: String) -> String {
        guard
            let path = getPathForImage(name: name)?.path,
            FileManager.default.fileExists(atPath: path) else {
            return "Error getting data."
        }
        
        do {
            try FileManager.default.removeItem(atPath: path)
            return "Successfuly deleted."
        } catch let error {
            return "Error deleting image \(error)"
        }
    }
     /*
      ✅ .urls(for: .cachesDirectory - это путь к папке .cachesDirectory через точку можно выбирать раздные папки в Файловом менеджере.
         in: .userDomainMask - это связанно сколько пользоваелей на устройстве, н айфоне только один пользователь поэтому пишем userDomainMask
      ✅ После того как указали путь на какую папку сохранить файл, нужно указать какой компонент будем туда добавлять реализуем это через .appendingPathComponent
      */
        func getPathForImage(name: String) -> URL? {
            guard
                let path = FileManager
                    .default
                    .urls(for: .cachesDirectory, in: .userDomainMask)
                    .first?
                    .appendingPathComponent(folderName)
                    .appendingPathComponent("\(name).jpg") else {
                print("Error getting path.")
                return nil
            }
            return path
        }
    }

/*
 ❌  let manager = LocalFileManager.instance - (прировняли manager к классу Синглтону LocalFileManager.instance, и через manager получаем доступ к функциям из класса Сингелтона LocalFileManager в этот класс
 */
class FileManagerViewModel: ObservableObject {
    
    @Published var image: UIImage? = nil
    let imageName: String = "Steve-jobs"
    let manager = LocalFileManager.instance
    @Published var infoMessege: String = ""
    
    init() {
       getImageFromAssetsFolder() // загружаем из Xcode из папки для фото Assets при запуске
       // getImageFromFileManager()
    }
    
    /*
     ✅ Мы приповняли imageName(с фото) прировняли к image = UIImage. В основном вью будем вызывать фото через vm.image И таким образом будем получать доступ фото

     */
    func getImageFromAssetsFolder() {
        image = UIImage(named: imageName)
    }
    
    /*
     ✅ В этой функции мы моожем получить данные из Файлового Менеджера ,это делается через функцию getImage которая находится  в классе Синголтон LocalFileManager она проверяет что файл сушествует по этому пути, а в нутри есть условие на функцию getPathForImage которая указывает откуда забирать данные в Файловом Менеджере (в нашем случае из папка с кэшом .cachesDirectory)
     */
    func getImageFromFileManager() {
        image = manager.getImage(name: imageName)
    }
    
   /*
     ✅ Функция записывает и сохраняет изображение в файловый менеджер на айфон, это делается через функцию saveImage которая находится  в классе Синголтон LocalFileManager в ней указываем в каком формате сохраняем данные(jpeg), а в нутри есть условие на функцию getPathForImage которая указывает путь куда записывать в Файловом Менеджере данные(в нашем случае папка с кэшом .cachesDirectory)
    ✅  infoMessege записывает в себя заначение полученое при вызове фенкции из Синглтона saveImage(она возврашяет -> String значение) и этот возврат значения мы  распечатываем в основной структуре Text(vm.infoMessege)
    ✴️ В оснвной структуре используем функцию vm.saveImage() в синей кнопке "Save to FM"

     */
    func saveImage() {
        guard let image = image else { return }
       infoMessege = manager.saveImage(image: image, name: imageName)
    }
    
    /*
     ✅ Удаляет файлы из Файлого Менеджера через функцию deleteImage в классе Синглтоне LocalFileManager, она проверяет есть ли такой компонент(путь) и если есть удаляет его
     ✅  infoMessege записывает в себя стринговое заначение полученое при вызове фенкции из Синглтона deleteImage(она возврашяет -> String значение) и этот возврат значения мы  распечатываем в основной структуре Text(vm.infoMessege)
     ✴️ В оснвной структуре используем функцию vm.deleteImage() в красной кнопке "Delete from FM"
     
     ❌ Функция deleteFolder() проверяет есть ли этот файл folderName в .cachesDirectory(кеш папке) и если есть, выпониться условие do { try FileManager.default.removeItem(atPath: path) - по удалению Папки-Файла(folderName)
     */
    func deleteImage() {
        infoMessege = manager.deleteImage(name: imageName)
        manager.deleteFolder()
    }
}

struct FileManagerBootcamp: View {
    
    @StateObject var vm = FileManagerViewModel()
    
    var body: some View {
        NavigationStack {
            VStack {
                
                if let image = vm.image {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 200, height: 200)
                        .clipped()
                        .cornerRadius(10)
                    
                    HStack {
                        Button {
                            vm.saveImage()
                        } label: {
                            Text("Save to FM")
                                .foregroundColor(.white)
                                .font(.headline)
                                .padding()
                                .padding(.horizontal)
                                .background(Color.blue)
                                .cornerRadius(10)
                        }
                        
                        Button {
                            vm.deleteImage()
                        } label: {
                            Text("Delete from FM")
                                .foregroundColor(.white)
                                .font(.headline)
                                .padding()
                                .padding(.horizontal)
                                .background(Color.red)
                                .cornerRadius(10)
                        }
                    }
                    Text(vm.infoMessege)
                        .font(.largeTitle)
                        .fontWeight(.semibold)
                        .foregroundStyle(.purple)
                    

                }
                Spacer()
            }
            .navigationTitle("File Manager")
        }
    }
}

#Preview {
    FileManagerBootcamp()
}
