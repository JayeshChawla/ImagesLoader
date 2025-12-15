//
//  ImageItem.swift
//  InterView_Test
//
//  Created by Jayesh on 11/12/25.
//

import Foundation

struct ImageItem: Codable {
    let id: String
    let thumbnail: ThumbnailImage
}

struct ThumbnailImage: Codable {
    let id: String
    let domain: String
    let basePath: String
    let key: String
    
    var imageURL: String {
        return "\(domain)/\(basePath)/0/\(key)"
    }
}
