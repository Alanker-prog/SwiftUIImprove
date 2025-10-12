//
//  DownloadingImagesRow.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 10.10.2025.
//

import SwiftUI

struct DownloadingImagesRow: View {
    
    let model: PhotoModel
    
    var body: some View {
        HStack {
            DownloadingImageView(url: model.url, key: "\(model.id)")
                .frame(width: 85, height: 85)
            VStack(alignment: .leading) {
                Text(model.name)
                    .font(.headline)
                Text(model.url)
                    .foregroundStyle(.gray)
                    .italic()
            }
            .frame(maxWidth: .infinity,  alignment: .leading)
        }
    }
}

#Preview {
    DownloadingImagesRow(model: PhotoModel(id: "", name: "", url: "https://i.imgflip.com/1ur9b0.jpg", width: 1, height: 2, box_count: 3))
                         
}


