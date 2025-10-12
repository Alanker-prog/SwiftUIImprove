//
//  PhotoModelCacheManager.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 11.10.2025.
//

import Foundation
import SwiftUI


class PhotoModelCacheManager {
    
    static let instanse = PhotoModelCacheManager()
    private init() {
        
    }
    
    var photoCache: NSCache<NSString, UIImage> = {
        var cache = NSCache<NSString, UIImage>()
        cache.countLimit = 200
        cache.totalCostLimit = 200_000_000 // 200 мегабит
        return cache
    }()
    
    func add(key: String, value: UIImage) {
        photoCache.setObject(value, forKey: key as NSString)
    }
    
    func get(key: String) -> UIImage? {
        return photoCache.object(forKey: key as NSString)
    }
}
