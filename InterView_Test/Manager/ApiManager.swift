//
//  ApiManager.swift
//  VasyERP
//
//  Created by Jayesh on 11/12/25.
//

import Foundation

enum DataError: Error {
    case invalidURl
    case invalidData
    case invalidResponse
    case message(Error?)
}

class ApiManager {
    
    static let shared = ApiManager()
    
    func reques<T: Codable>(
        model: T.Type,
        type: EndPointTypes
    ) async throws -> T {
        
        print(type.url)
        guard let url = type.url else { throw DataError.invalidURl }
    
        var request = URLRequest(url: url)
        request.httpMethod = type.methods.rawValue
        request.allHTTPHeaderFields = type.headers
        
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            
            if let httpResponse = response as? HTTPURLResponse {
                guard 200 ... 299 ~= httpResponse.statusCode else {
                    throw DataError.invalidResponse
                }
            }
            
            let decodeData = try JSONDecoder().decode(model, from: data)
            return decodeData
        } catch {
            throw DataError.message(error)
        }
    }
}
