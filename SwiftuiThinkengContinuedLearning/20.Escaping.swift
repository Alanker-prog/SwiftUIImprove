//
//  20.Escaping.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 24.09.2025.
//

import SwiftUI

class EscapingViewModel: ObservableObject {
    @Published var text: String = "Hello"
    
    /*
     ✅ 1) Для downlodinData()
        let newData = downlodinData()
        text = newData
    
     ✅ 2) Для downlodinData2()
     func getData() {
     downlodinData2 { (returnedData) in
          text = returnedData
     }
     ✴️ 2) Описание: Пишем downlodinData2 отрываем круглую скобку открываем Стринговое(String) -> Void) замыкание -> далее что бы развернуть замыкание жмем на (String) и жмем энтер, поле того как замыкание развернулось пишем returnedData(можно написать и другие названия), а теле замыкания пишем  text = returnedData
     
     ✅ 3) Для downlodinData3()
     func getData() {
         downlodinData3 { [weak self] (returnedData) in
            self?.text = returnedData
         }
     ✴️ 3) Описание: Так как downlodinData3 с осинхронным замыканием(тоесть с задержкой) мы дожны указать сильную сылку self и далее сделать ее слабой [weak self] и сделать self? не обязательной. Асинхронный код не отработает пока мы его не вызовем(он как бы спящий код)
     
     ✅ 4) Для downlodinData4()
     func getData() {
         downlodinData4 { [weak self] (returnedData) in
             self?.text = returnedData.data
         }
     ✴️ 4) Описание: Все так же как в 3 варианте, только после returnedData мы через точку можем вызывать все данные из модели DownloudResult.data (котрую специально для этого создали)
     
     ✅ 5) Для downlodinData5()
     func getData() {
         downlodinData5 { [weak self] (returnedData) in
             self?.text = returnedData.data
         }
     ✴️ 5) Описание: Код точно такойже как и для 4 версии
     */
    
    func getData() {
        downlodinData5 { [weak self] (returnedData) in
            self?.text = returnedData.data
        }
    }
    
    /*-> String Синхронный код, выполняется немедленно с верху в низ и возвращает  return "New data" (строку)*/
    func downlodinData() -> String {
        return "New data"
    }
    
    
    //❌ (_ data: String) - Нижнее подчеркивание важно,при вызове этой функции мы сможем отлечить внещнее имя data от внутренее имя data что в теле функции
    
    //❌ (_ data: String) -> Void) и (_ data: String) -> ()) одно и тоже можно не писать слово Void
    
    /*
     completion: - это дополнительный параметр завершения (можно написать что угодно в место слова completion, НО почти все разработчики пишут completion или handler!
     (completion: (_ data: String) -> Void) по сути это функция в функции и мы можем вызвать эту функцию для возврата данных , пишем completion далее открываем скобку выбираем завешение и вставляем наши новые данные ("New data") Готовый вариант: completion("New data")
     */
    func downlodinData2(completion: (_ data: String) -> Void) {
        completion("New data")
    }
    
    /*
     ✴️ 3) Описание: К downlodinData3 так как мы указали осинхронную очередь asyncAfter с задержкой, а (_ data: String) -> ()) это синхронный код которому нужно немедленно выполнить код происходит конфликт и ошибка, для того что бы решить кофликт добавляем @escaping(убегающее или сбегающее замыкание). И так ка это осинхронный код(ОБЫЧНО ОСИНХРОННЫЙ КОД С ЗАДЕРЖКОЙ ИСПОЛЬЗУЮТ ПРИ ЗАГРУЗКЕ ДАННЫХ ИЗ ИНТЕРНЕТА) нам нужно на вехру при вызове downlodinData3 указать self? и [wiak self]
     */
    func downlodinData3(completion: @escaping (_ data: String) -> ()) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            completion("New data")
        }
    }
    
    /*
   Для downlodinData4 мы создали структуру(модель) DownloudResult(так удобнее получать данные если у вас много вводных парметров для загрузки , их можно все указать в модели и при вызове данных ко всем перменным модели мы получаем быстрый доступ
     */
    func downlodinData4(completion: @escaping (DownloudResult) -> ()) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            let result = DownloudResult(data: "New data!")
            completion(result)
        }
    }
    
    /*
     Для downlodinData5 мы создали typealias DownloudCompletion и сделали код еще читабельней вместо
     @escaping (DownloudResult) -> ())  мы сократили его до @escaping DownloudCompletion)
     */
    func downlodinData5(completion: @escaping DownloudCompletion) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            let result = DownloudResult(data: "New data!")
            completion(result)
        }
    }
}

struct DownloudResult {
    let data: String
}

typealias DownloudCompletion = (DownloudResult) -> ()

struct EscapingBootcamp: View {
    
    @StateObject var vm = EscapingViewModel()
    
    var body: some View {
        Text(vm.text)
            .font(.largeTitle)
            .fontWeight(.semibold)
            .foregroundStyle(.blue)
            .onTapGesture {
                vm.getData()
            }
    }
}

#Preview {
    EscapingBootcamp()
}
