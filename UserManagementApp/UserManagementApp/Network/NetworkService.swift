//
//  NetworkService.swift
//  UserManagementApp
//
//  Created by velanganni.anthonysamy on 24/03/26.
//

import Foundation
import Combine

final class NetworkService {

    static let shared = NetworkService()
    private init() {}

    func request<T: Decodable>(_ endpoint: Endpoint, as type: T.Type) -> AnyPublisher<T, APIError> {
        guard let request = endpoint.urlRequest else {
            return Fail(error: APIError.invalidURL).eraseToAnyPublisher()
        }

        return URLSession.shared.dataTaskPublisher(for: request)
            .tryMap { data, response -> Data in
                guard let http = response as? HTTPURLResponse else { throw APIError.noData }
                guard (200...299).contains(http.statusCode) else { throw APIError.serverError(http.statusCode) }
                return data
            }
            .decode(type: T.self, decoder: JSONDecoder())
            .mapError { ($0 as? APIError) ?? APIError.unknown($0) }
            .eraseToAnyPublisher()
    }
}
