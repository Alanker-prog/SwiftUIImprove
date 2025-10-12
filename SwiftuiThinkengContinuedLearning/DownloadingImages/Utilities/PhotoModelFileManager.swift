//
//  PhotoModelFileManager.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 11.10.2025.
//

import Foundation
import SwiftUI


class PhotoModelFileManager {
    
    static let instanse = PhotoModelFileManager()
    let folderName = "PhotoLibrary"
    
    
    private init() {
        createFolderIfNeeded()
    }
    
    
    func createFolderIfNeeded() {
        guard let url = gerFolderPath() else {return}
        
        if !FileManager.default.fileExists(atPath: url.path) {
            do {
                try FileManager.default.createDirectory(at: url, withIntermediateDirectories: true, attributes: nil)
                print("Created folder")
            } catch let error {
                print("Error creating folder \(error.localizedDescription)")
            }
        }
    }
    
    
    private func gerFolderPath() -> URL? {
        return FileManager
            .default
            .urls(for: .cachesDirectory, in: .userDomainMask)
            .first?
            .appendingPathComponent(folderName)
    }
    
    
    private func getImagePath(key: String) -> URL? {
        guard let folder = gerFolderPath() else {
            return nil
        }
        return folder.appendingPathComponent(key + ".png")
    }
    
    func add(kay: String, value: UIImage) {
        guard
            let data = value.pngData(),
            let url = getImagePath(key: kay) else { return }
        
        do {
            try data.write(to: url)
        } catch let error {
            print("Error writing to url \(url.absoluteString): \(error.localizedDescription)")
        }
    }
    
    func get(key: String) -> UIImage? {
        guard
            let url = getImagePath(key: key),
                FileManager.default.fileExists(atPath: url.path) else {
            return nil
        }
        return UIImage(contentsOfFile: url.path)
    }
}
