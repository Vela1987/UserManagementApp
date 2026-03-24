//
//  UserEndpoint.swift
//  UserManagementApp
//
//  Created by velanganni.anthonysamy on 24/03/26.
//

import Foundation

private let bearerToken = "14af520f59f34ada404f6d86571160255401e4f56a8e7d91523e7e3e5dc9cc8f"

enum UserEndpoint: Endpoint {
    case listUsers
    case createUser(CreateUserInput)
    case updateUser(userId: Int, UpdateUser)

    var baseURL: String { "https://gorest.co.in/public/v2" }

    var path: String {
        switch self {
        case .listUsers, .createUser:
            return "/users"
        case .updateUser(let userId, _):
            return "/users/\(userId)"
        }
    }

    var method: HTTPMethod {
        switch self {
        case .listUsers:  return .get
        case .createUser: return .post
        case .updateUser: return .patch
        }
    }

    var headers: [String: String]? {
        ["Authorization": "Bearer \(bearerToken)", "Content-Type": "application/json"]
    }

    var body: Data? {
        switch self {
        case .createUser(let request):
            return try? JSONEncoder().encode(request)
        case .updateUser(_, let request):
            return try? JSONEncoder().encode(request)
        case .listUsers:
            return nil
        }
    }
}
