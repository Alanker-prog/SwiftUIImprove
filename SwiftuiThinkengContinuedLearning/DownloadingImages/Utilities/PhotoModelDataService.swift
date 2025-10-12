//
//  PhotoModelDataService.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 09.10.2025.
//

import Foundation
import Combine

class PhotoModelDataService {
    
    static let instance = PhotoModelDataService() // Singleton
    
    @Published var photoModels: [PhotoModel] = []
    var concellables = Set<AnyCancellable>()
    
    private init() {
        downloadData()
    }
    
    
    func downloadData() {
        guard let url = URL(string: "https://api.imgflip.com/get_memes") else { return }
        
        URLSession.shared.dataTaskPublisher(for: url)
            .subscribe(on: DispatchQueue.global(qos: .background))
            .receive(on: DispatchQueue.main)
            .tryMap(handleOutput)
            .decode(type: ApiResponse.self, decoder: JSONDecoder())
            .sink { (complition) in
                switch complition {
                case .finished:
                    break
                case .failure(let error):
                    print("Error downloading data. \(error)")
                }
            } receiveValue: { [weak self] returnedResponse in
                        self?.photoModels = returnedResponse.data.memes
            }
            .store(in: &concellables)
    }
    
    private func handleOutput(output: URLSession.DataTaskPublisher.Output) throws -> Data {
        guard
            let response = output.response as? HTTPURLResponse,
            response.statusCode >= 200 && response.statusCode < 300 else {
            throw URLError(.badServerResponse)
        }
        return output.data
    }
}
