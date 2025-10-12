//
//  DownloadingImagesView.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 09.10.2025.
//

// Codable
// Background threads
// weak self
// Combine
// Publishers and Subscribers
// FileManager
// NSCache

import SwiftUI

struct DownloadingImagesBootcamp: View {
    
    @StateObject var vm = DownloadingImagesViewModel()
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(vm.dataArray) { model in
                    DownloadingImagesRow(model: model)
                }
            }
            .navigationTitle("Downloading Images!")
        }
        
    }
}

#Preview {
    DownloadingImagesBootcamp()
}
