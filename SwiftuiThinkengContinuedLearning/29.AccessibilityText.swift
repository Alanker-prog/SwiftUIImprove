//
//  29.AccessibilityText.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 12.10.2025.
//

import SwiftUI

// Dynamic text:
/*
 ✴️ Урок про динамический текст, нужно убудиться что текст выглядит хорошо на всех моделях айфонов и даже на самых малиньеких айфонах. Так как некотырые пользователи могут изменить размер шрифта, и шрифт или иконка может отобразиться некорректно
 
 ❌ MARK: Избегать жестких привязанных рамок к тексту -> .frame(height: 100), мы специально сделали фон у VStackа красным что бы видеть рамки ячейки у текста, и если применить жесткую рамку текст будет отображаться не корекктно, если увеличить текст рамка останеться маленькой, а тест будет отображаться некорректно
 
 ❌ MARK: Для того что бы быстро поспотреть и проверить все варианты размеры текста сразу -> под Canvas нажимаем 6 квадратиков под канвас сразу отбразит много телефонов все возможнве варианты.
 
 ✅ .font(.system(size:20)) - Если мы используем иконки systemName они изменяют маштаб вместе с текстом, если наш значек находится в кнопке иногда мы хотим избежать иминения размера значка в следствии и кнопки , для этого к Image(systemName: "heart.fill") можно добавить модификатор .font(.system(size: 20))
 
 ✅ .lineLimit(3) - К примеру мы хотим сделать текст в три строки, что бы ячейка в которой находится текст сильно не увеличивалась во вертикали(в высоту)
 
 ✅ @Environment(\.sizeCategory) var sizeCategory
    ➡️ @Environment — это property wrapper (обёртка), позволяющая получить значение из окружения (environment) SwiftUI.
    ➡️ \. — это ключ пути (key path) к свойству в окружении.
    ➡️ sizeCategory - это значение типа -> ContentSizeCategory(категория размера контента) - он включает в себя все возможные размеры(котигории) контента.
    ⚠️ Получается через окружение @Environment(\.sizeCategory) мы получаем доступ ко все размерам контента. И далее создаем extension(расширение) ContentSizeCategory и указываем в его внутренней переменной  var customMinScaleFactor: Условия размера для тех или иных категорий размера контента ,где 1.0 = 100% размера.
    ⚠️  .minimumScaleFactor(sizeCategory.customMinScaleFactor) И далее у метода  .minimumScaleFactor через пременную var sizeCategory вызываем внутренюю пременую расширения с условиями размера контента
  
 ✅ .minimumScaleFactor - Минимальный коифицент маштабирования. Это модификатор уменьшения размера шрифта от размера шрифта который установил пользователь, гда (1.0) = 100% (тоесть мы можем задать условия что если пользователь увеличит шрифт , мы под капотом скоректируем размер нашего текста в приложении на (0.8) от текста который установил пользователь что бы текст в нашем приложении выглядел корекктно. И мы прописываем
     в условиях расширения -> extension ContentSizeCategory, реализуя это через switch и case
 */

struct AccessibilityTextBootcamp: View {
    
    @Environment(\.sizeCategory) var sizeCategory
    
    var body: some View {
        NavigationStack {
            List {
                ForEach (1..<10) { _ in
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Image(systemName: "heart.fill")
                               // .font(.system(size:20))
                            Text("Welcome to my app")
                                .font(.title)
                        }
                        Text("This is some longer text, that expands to multiple rows")
                            .font(.subheadline)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .lineLimit(3)
                            .minimumScaleFactor(sizeCategory.customMinScaleFactor)
                    }
                   //❌ .frame(height: 100)
                    .background(Color.red)
                }
            }
            .listStyle(PlainListStyle())
            .navigationTitle("Hello world")
        }
    }
}

extension ContentSizeCategory {
    
    var customMinScaleFactor: CGFloat {
        switch self {
        case.extraSmall, .small, .medium:
            return 1.0
        case.large, .extraLarge, .extraExtraLarge:
            return 0.8
        default:
            return 0.85
        }
    }
}


#Preview {
    AccessibilityTextBootcamp()
}
