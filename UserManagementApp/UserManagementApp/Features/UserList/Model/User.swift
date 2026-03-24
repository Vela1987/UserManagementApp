//
//  User.swift
//  UserManagementApp
//
//  Created by velanganni.anthonysamy on 24/03/26.
//

import Foundation

struct User: Codable, Identifiable {
    let id: Int
    let name: String
    let email: String
    let gender: String
    let status: String
}
