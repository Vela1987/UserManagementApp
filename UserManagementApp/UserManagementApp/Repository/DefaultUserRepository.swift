//
//  DefaultUserRepository.swift
//  UserManagementApp
//
//  Created by velanganni.anthonysamy on 24/03/26.
//

import Combine

final class DefaultUserRepository: UserRepository {

    private let network: NetworkService

    init(network: NetworkService = .shared) {
        self.network = network
    }

    func fetchUsers() -> AnyPublisher<[User], APIError> {
        network.request(UserEndpoint.listUsers, as: [User].self)
    }

    func createUser(_ input: CreateUserInput) -> AnyPublisher<User, APIError> {
        network.request(UserEndpoint.createUser(input), as: User.self)
    }

    func updateUser(userId: Int, _ request: UpdateUser) -> AnyPublisher<User, APIError> {
        network.request(UserEndpoint.updateUser(userId: userId, request), as: User.self)
    }
}
