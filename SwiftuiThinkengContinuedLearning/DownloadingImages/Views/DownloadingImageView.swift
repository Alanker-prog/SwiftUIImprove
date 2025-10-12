//
//  DownloadingImageView.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 10.10.2025.
//

import SwiftUI

struct DownloadingImageView: View {
    
    @StateObject var loader: ImageLoadingViewModel
    
    init(url: String, key: String) {
        _loader = StateObject(wrappedValue: ImageLoadingViewModel(url: url, key: key))
    }
    
    var body: some View {
        ZStack {
            if loader.isLoading {
                ProgressView()
            } else if let image = loader.image {
                Image(uiImage: image)
                    .resizable()
                    .clipShape(.circle)
            }
        }
    }
}

#Preview {
    DownloadingImageView(url: "https://images.dog.ceo/breeds/cattledog-australian/IMG_1062.jpg", key: "5")
        .frame(width: 75, height: 75)
}
