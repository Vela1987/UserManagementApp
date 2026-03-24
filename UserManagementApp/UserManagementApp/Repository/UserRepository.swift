//
//  UserRepository.swift
//  UserManagementApp
//
//  Created by velanganni.anthonysamy on 24/03/26.
//

import Combine

protocol UserRepository {
    func fetchUsers() -> AnyPublisher<[User], APIError>
    func createUser(_ input: CreateUserInput) -> AnyPublisher<User, APIError>
    func updateUser(userId: Int, _ request: UpdateUser) -> AnyPublisher<User, APIError>
}
