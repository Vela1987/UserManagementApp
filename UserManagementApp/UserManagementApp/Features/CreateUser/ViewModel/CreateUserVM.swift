//
//  CreateUserVM.swift
//  UserManagementApp
//
//  Created by velanganni.anthonysamy on 24/03/26.
//

import Foundation
import Combine

final class CreateUserVM {

    @Published private(set) var isSubmitting = false
    @Published private(set) var errorMessage: String?

    var onUserCreated: ((User) -> Void)?
    let userCreated = PassthroughSubject<User, Never>()

    private let repository: UserRepository
    private var cancellables = Set<AnyCancellable>()

    init(repository: UserRepository = DefaultUserRepository()) {
        self.repository = repository
    }

    func submit(name: String, email: String, gender: String, status: String) {
        let input = CreateUserInput(name: name, email: email, gender: gender, status: status)
        isSubmitting = true
        repository.createUser(input)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] completion in
                self?.isSubmitting = false
                if case .failure(let error) = completion {
                    self?.errorMessage = error.localizedDescription
                }
            } receiveValue: { [weak self] user in
                self?.onUserCreated?(user)
                self?.userCreated.send(user)
            }
            .store(in: &cancellables)
    }
}
