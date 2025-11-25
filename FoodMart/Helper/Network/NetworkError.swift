//
//  NetworkError.swift
//  FoodMart
//
//  Created by Prasha Maskey on 2025-11-22.
//

import Foundation

enum NetworkError: Error {
    case invalidURL
    case decodingFailed
    case serverError
    case unknown
}
