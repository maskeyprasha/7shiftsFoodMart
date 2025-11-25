//
//  NetworkManager.swift
//  FoodMart
//
//  Created by Prasha Maskey on 2025-11-22.
//

import Foundation

protocol NetworkManagerProtocol {
    func fetchData<T: Decodable>(from endPoints: Endpoints) async throws -> T
}

final class NetworkManager: NetworkManagerProtocol {
    
    func fetchData<T: Decodable>(from endPoints: Endpoints) async throws -> T {
        guard let url = URL(string: endPoints.getURL()) else {
            throw NetworkError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              200..<300 ~= httpResponse.statusCode else {
            throw NetworkError.serverError
        }
        
        do {
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            throw NetworkError.decodingFailed
        }
    }
    
}
