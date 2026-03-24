//
//  CreateUserInput.swift
//  UserManagementApp
//
//  Created by velanganni.anthonysamy on 24/03/26.
//

import Foundation

struct CreateUserInput: Encodable {
    let name: String
    let email: String
    let gender: String
    let status: String
}
