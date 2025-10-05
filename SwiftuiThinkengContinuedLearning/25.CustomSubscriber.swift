//
//  25.CustomSubscriber.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 02.10.2025.
//

import SwiftUI
import Combine

class CustomSubscriberViewModel: ObservableObject {
    
    // ❌ @Published - это издатель котрый обновляет и записывает в себя данные если они изменились( тоесть когда пользователь что то нажимает на экране и что то меняется за этими изминениями следит  @Published и если что то измениловь он сохраняет эти изменения в себя
    
    // ❌  Set<AnyCancellable>() используется когда много публикуемых данных .publish тогда нужно создать Set<AnyCancellable>() (что то типа массива где записываются данные  и их изминениях. И также через него можно отменить все действия в функциях)
    
    @Published var count: Int = 0
    var cancellables = Set<AnyCancellable>()
    
    @Published var textFieldText: String = ""
    @Published var textIsValid: Bool = false
    
    @Published var showButton: Bool = false
    
    init() {
        setUpTimer()
        addTextFieldSubscriber()
        addButtonSubscriber()
    }
    
    /*
     ✅ .map { (text) -> Bool in - по сути преобразует стирнгу из $textFieldText в булевый тип данных.
     И в теле .map пишем уловие через (text) если в text.count > 3 больше трех символов возвращаем true, а если не вернем false
     ❌ Теперь если у нас боьше 3 символов в  $textFieldText(текстовом поле) значение будет true , если меньше 3 символов будет false
     ✅ .assign(to: \.textIsValid, on: self) - это как бы назначает, записывает и подтверждает значение .textIsValid true или false и что оно действительное -> on: self
     ❌ Почему мы не используем .assign в коде?! Потому что .sink унивесальнее и в .sink мы можем использовать слабые ссылки, а в .assign их нет!
     ✅  .store(in: &cancellables) - хрянтся эти данные в переменной cancellables и все изминения записываются туда же. Также через эту пременную можно отменить эту функцию
     ✅ .debounce это небольшая задержка, ее часто используют с текстовыми полями или для строки поиска . Она делает задерку на условия в этой функции, тоесть на больше 3 символов или нет, и отображение красного крестика или зеленой галочки в текстовом поле будет с задержкой 0,5 сек
     */
    func addTextFieldSubscriber() {
        $textFieldText
            .debounce(for: .seconds(0.5), scheduler: DispatchQueue.main)
            .map { (text) -> Bool in
                if text.count > 3 {
                    return true
                }
                return false
            }
           // .assign(to: \.textIsValid, on: self)
            .sink(receiveValue: { [weak self] (isValid) in
                self?.textIsValid = isValid
            })
            .store(in: &cancellables)
                
    }
    
    /*
     Код для отмены таймера, в условиях таймер досчитает тоько до 10 и остановится: (его нужно вставить в тело .sink)
     if self.count >= 10 {
         for item in self.cancellables{
             item.cancel()
         }
     }
     
     ✅ Timer.publish - публикуем таймер , (every: 1, - заданое дейстивие будет происходить каждую секунду , on: .main - в главном потоке , in: .common) - обыкновенный таймер
     ✅ .autoconnect() - просто автоматически подлючает таймер
     ✅ .sink - в теле синк все условия что должен будет делать опубликованный таймер
     ✅ .store(in: &cancellables) - указывает где мы храним данные нашего  таймера
     */
    func setUpTimer() {
       Timer
            .publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink {[weak self]  _ in
                guard let self = self else { return }
                self.count += 1
                
                if self.count >= 10 {
                    for item in self.cancellables{
                        item.cancel()
                    }
                }
                
            }
            .store(in: &cancellables)
    }
    
    /*
     Эта функция для кнопки "Submit"
     ✅ В этой функции обьеденяем два @Published, первый $textIsValid. Второй мы добавляем через специальный модификатор .combineLatest(объеденить с последним), Он объеденяет два @Published: $textIsValid + $count
     ✅ И далее в .sink(синхранизация) мы их ибъеденяем (isValid, count)
     ✅ Пишем условия через guard, if isValid && count >= 5(если isValid равен true и count больше 5) тогда self.showButton = true(показываем кнопку). Ниже в кнопке мы прописали условия .opacity(vm.showButton ? 1.0 : 0.5) если showButton равен true показываем кнопку, а если false кнопка будет отображаться полупрозрачной, эти условия выполняются в этой функции
     */
    func addButtonSubscriber() {
        $textIsValid
            .combineLatest($count)
            .sink { [weak self] (isValid, count) in
                guard let self = self else { return }
                if isValid && count >= 5 {
                    self.showButton = true
                } else {
                    self.showButton = false
                }
            }
            .store(in: &cancellables)
    }
    
}

struct CustomSubscriberBootcamp: View {
    
    @StateObject var vm = CustomSubscriberViewModel()
    
    var body: some View {
        VStack {
            Text("\(vm.count)")
            
            /*
             ✅ Тут мы через .overlay(наложение) в ZStackе поверх TextField накладываем наложение и через .opacity определяем видно их или нет
             vm.textIsValid ? 0.0 : 1.0 - Если поле заполненно прозрачность будет равна 0.0 и красный крестик не будет виден , а если не заполнено равен 1.0 и крестик будет виден. Для .opacity зеленой галочки делаем ровно обратное действие (vm.textIsValid ? 1.0 : 0.0)
             ✅ vm.textFieldText.count < 1 ? 0.0 : - если в текстовом поле меньше одного символа то краный крестик не будет отбражаться ? 0.0 а если больше одного символа : выполнится нижнее условие vm.textIsValid ? 0.0 : 1.0)
             
             ✅ .opacity(vm.showButton ? 1.0 : 0.5) если showButton равен true показываем кнопку, а если false кнопка будет отображаться полупрозрачной, эти условия выполняются в функции addButtonSubscriber()
             ✅.disabled(!vm.showButton) - если не showButton не true кнопка будет отключена
             */
            TextField("Type something here... ", text: $vm.textFieldText)
                .padding(.leading)
                .frame(height: 55)
                .font(.headline)
                .background(Color(#colorLiteral(red: 0.8039215803, green: 0.8039215803, blue: 0.8039215803, alpha: 1)))
                .cornerRadius(11)
                .overlay(
                    ZStack {
                        Image(systemName: "xmark")
                            .foregroundStyle(.red)
                            .opacity(
                                vm.textFieldText.count < 1 ? 0.0 :
                                    vm.textIsValid ? 0.0 : 1.0)
                            
                        Image(systemName: "checkmark")
                            .foregroundStyle(.green)
                            .opacity(vm.textIsValid ? 1.0 : 0.0)
                    }
                        .font(.title)
                        .padding(.trailing)
                    , alignment: .trailing
                )
            Button {
                
            } label: {
                Text("Submit".uppercased())
                    .font(.headline)
                .foregroundColor(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.blue)
                    .cornerRadius(10)
                    .opacity(vm.showButton ? 1.0 : 0.5)
            }
            .disabled(!vm.showButton)

        }
        .padding()
    }
}

#Preview {
    CustomSubscriberBootcamp()
}
