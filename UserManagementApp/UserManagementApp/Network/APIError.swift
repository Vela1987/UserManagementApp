//
//  APIError.swift
//  UserManagementApp
//
//  Created by velanganni.anthonysamy on 24/03/26.
//

import Foundation

enum APIError: Error, LocalizedError {
    case invalidURL
    case noData
    case serverError(Int)
    case unknown(Error)

    var errorDescription: String? {
        switch self {
        case .invalidURL:           return "Invalid URL"
        case .noData:               return "No data received"
        case .serverError(let code):return "Server error (status \(code))"
        case .unknown(let error):   return error.localizedDescription
        }
    }
}
