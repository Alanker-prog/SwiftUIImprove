//
//  PhotoModel.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 09.10.2025.
//

import Foundation


struct ApiResponse: Decodable {
    let success: Bool
    let data: MemesData
}

struct MemesData: Decodable {
    let memes: [PhotoModel]
}

struct PhotoModel: Identifiable, Decodable {
    let id: String
    let name: String
    let url: String
    let width: Int
    let height: Int
    let box_count: Int
}




/*
 "success": true,
   "data": {
     "memes": [
       {
         "id": "181913649",
         "name": "Drake Hotline Bling",
         "url": "https://i.imgflip.com/30b1gx.jpg",
         "width": 1200,
         "height": 1200,
         "box_count": 2,
         "captions": 1470750
       },
 */


//
//struct PhotoModel: Identifiable, Codable {
//    let albumId: Int
//    let id: Int
//    let title: String
//    let url: String
//    let thumbnailUrl: String 
//}
/*
 {
     "albumId": 1,
     "id": 1,
     "title": "accusamus beatae ad facilis cum similique qui sunt",
     "url": "https://via.placeholder.com/600/92c952",
     "thumbnailUrl": "https://via.placeholder.com/150/92c952"
   },
 */
