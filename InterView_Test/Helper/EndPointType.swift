//
//  EndPointType.swift
//  VasyERP
//
//  Created by Jayesh on 11/12/25.
//

import Foundation

enum HTTPMethods: String {
    case get = "GET"
    case post = "POST"
}

protocol EndPointTypes {
    var path: String { get }
    var baseURL: String { get }
    var url: URL? { get }
    var methods: HTTPMethods { get }
    var headers: [String: String]? { get }
}

enum EndPointItem {
    case mediaCoverages(limit: Int, offset: Int)
}


extension EndPointItem: EndPointTypes {
    var path: String {
        return "/api/v2/content/misc/media-coverages"
    }
    
    var baseURL: String {
        switch self {
        case .mediaCoverages:
            return "https://acharyaprashant.org"
        }
    }
    
    var url: URL? {
        switch self {
        case .mediaCoverages(let limit, let offset):
            var componets = URLComponents(string: baseURL + path)
            componets?.path = path
            componets?.queryItems = [
                URLQueryItem(name: "limit", value: "\(limit)"),
                URLQueryItem(name: "offset", value: "\(offset)")
            ]
            
            return componets?.url
        }
    }
    
    var methods: HTTPMethods {
        return .get
    }
    
    var headers: [String : String]? {
        return nil
    }
}
