//
//  UserListVM.swift
//  UserManagementApp
//
//  Created by velanganni.anthonysamy on 24/03/26.
//

import Foundation
import Combine

final class UserListVM {

    @Published private(set) var users: [User] = []
    @Published private(set) var isLoading = false
    @Published private(set) var errorMessage: String?

    private let repository: UserRepository
    private var cancellables = Set<AnyCancellable>()

    init(repository: UserRepository = DefaultUserRepository()) {
        self.repository = repository
    }

    func loadUsers() {
        isLoading = true
        repository.fetchUsers()
            .receive(on: DispatchQueue.main)
            .sink { [weak self] completion in
                self?.isLoading = false
                if case .failure(let error) = completion {
                    self?.errorMessage = error.localizedDescription
                }
            } receiveValue: { [weak self] users in
                self?.users = users
            }
            .store(in: &cancellables)
    }

    func insertUser(_ user: User) {
        users.insert(user, at: 0)
    }

    func replaceUser(_ updated: User) {
        guard let index = users.firstIndex(where: { $0.id == updated.id }) else { return }
        users[index] = updated
    }
}
