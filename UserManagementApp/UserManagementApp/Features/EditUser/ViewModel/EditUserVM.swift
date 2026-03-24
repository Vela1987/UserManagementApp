//
//  EditUserVM.swift
//  UserManagementApp
//
//  Created by velanganni.anthonysamy on 24/03/26.
//

import Foundation
import Combine

final class EditUserVM {

    @Published private(set) var isSubmitting = false
    @Published private(set) var errorMessage: String?

    var onUserUpdated: ((User) -> Void)?
    let userUpdated = PassthroughSubject<User, Never>()

    private let repository: UserRepository
    private var cancellables = Set<AnyCancellable>()

    init(repository: UserRepository = DefaultUserRepository()) {
        self.repository = repository
    }

    func update(userId: Int, name: String, email: String, gender: String, status: String) {
        let request = UpdateUser(name: name, email: email, gender: gender, status: status)
        isSubmitting = true
        repository.updateUser(userId: userId, request)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] completion in
                self?.isSubmitting = false
                if case .failure(let error) = completion {
                    self?.errorMessage = error.localizedDescription
                }
            } receiveValue: { [weak self] user in
                self?.onUserUpdated?(user)
                self?.userUpdated.send(user)
            }
            .store(in: &cancellables)
    }
}
