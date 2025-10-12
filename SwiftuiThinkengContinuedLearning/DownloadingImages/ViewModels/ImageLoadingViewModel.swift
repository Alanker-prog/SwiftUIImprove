//
//  ImageLoadingViewModel.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 10.10.2025.
//

import Foundation
import SwiftUI
import Combine

class ImageLoadingViewModel: ObservableObject {
    
    @Published var image: UIImage? = nil
    @Published var isLoading: Bool = false
    
    var concellables: Set<AnyCancellable> = []
    let manager = PhotoModelCacheManager.instanse
    
    let urlString: String
    let imageKey: String
    
    
    init(url: String, key: String) {
        urlString = url
        imageKey = key
        downloadImage()
    }
    
    func getImage() {
        if let saveImage = manager.get(key: imageKey) {
            image = saveImage
            print("Image loaded from cache!")
        } else {
            downloadImage()
            print("Image not loaded from cache! Downloading now!")
        }
    }
    
    
    func downloadImage() {
        print("Downloading image now!")
        isLoading = true
        guard let url = URL(string: urlString) else {
            isLoading = false
            return
        }
        
        URLSession.shared.dataTaskPublisher(for: url)
            .map {UIImage(data: $0.data) }
            .receive(on: DispatchQueue.main)
            .sink { [weak self] (_) in
                self? .isLoading = false
            } receiveValue: { [weak self] (returnedImage) in
                guard
                    let self = self,
                    let image = returnedImage else { return }
                self.image = image
                self.manager.add(key: imageKey, value: image)
            }
            .store(in: &concellables)

    }
    
}
