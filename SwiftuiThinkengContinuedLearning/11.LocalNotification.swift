//
//  11.LocalNotification.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 18.09.2025.
//

import SwiftUI
import UserNotifications
import CoreLocation // фреймворк для определения местоположения(для всплывающих сообщений)


class NotificationManger {
    
    static let instance = NotificationManger() //Singeleton
    
    /// Запрос разрешения на уведомления
    func requeestAuthorization() {
        let options: UNAuthorizationOptions = [.alert, .sound, .badge]
        UNUserNotificationCenter.current().requestAuthorization(options: options) { success, error in
            if let error = error {
                print("Error requesting authorization: \(error)")
            } else if success {
                print (success ? "✅ Authorization granted" : "❌ Authorization denied")
            }
        }
    }
    
    /// Планирование уведомления
    func scheduleNotification() {
        
        let content = UNMutableNotificationContent()
        content.title = "Новый месяц!"
        content.subtitle = "Самое время поставить цели 📆"
        content.sound = .default
        content.badge = 1
        
        //✅ Настройка уведамлений по времени
        // ( Проблема с этим методом если я выхожу из приложения позже 5 сек то сообшение не срабатывает)
       // let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 5.0, repeats: false)
        
//        //✅ Настройка уведамлений по дате
//        // Уведомление будет приходить 1-го числа каждого месяца в 10:00
//        var dataComponents = DateComponents()
//        dataComponents.day = 1
//        dataComponents.hour = 10
//        dataComponents.minute = 0
//        //dataComponents.weekOfMonth = 1 //первая неделя каждого месяца
//        let trigger = UNCalendarNotificationTrigger(dateMatching: dataComponents, repeats: true)

        //✅ Настройка уведамлений по локации
        
        let coordinates = CLLocationCoordinate2D(latitude: 55.751574, longitude: 37.617633)
        
        let region = CLCircularRegion(
            center: coordinates,
            radius: 50,
            identifier: UUID().uuidString)
        region.notifyOnEntry = true  // Уведомление сработает при в ходе в эту локацию
        region.notifyOnExit = true   // Уведомление сработает при выходе из этой локации
        let trigger = UNLocationNotificationTrigger(region: region, repeats: true)
        
        
        let request = UNNotificationRequest(
            identifier: UUID().uuidString,
            content: content,
            trigger: trigger)
        UNUserNotificationCenter.current().add(request)
            
        }
    
    /// Сброс badge на иконке
        func resetBadge() {
            if #available(iOS 16.0, *) {
                UNUserNotificationCenter.current().setBadgeCount(0)
            } else {
                UIApplication.shared.applicationIconBadgeNumber = 0
            }
        }
    }
    



struct LocalNotificationBootcamp: View {
    var body: some View {
        VStack(spacing: 20.0) {
            Button("Запросить разрешение") {
                NotificationManger.instance.requeestAuthorization()
            }
            Button("Запланировать уведомление") {
                NotificationManger.instance.scheduleNotification()
            }
        }
        .onAppear {
            UNUserNotificationCenter.current().setBadgeCount(0)
        }
    }
}

#Preview {
    LocalNotificationBootcamp()
}
