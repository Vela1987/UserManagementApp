//
//  Constants.swift
//  UserManagementApp
//
//  Created by velanganni.anthonysamy on 24/03/26.
//

import Foundation

enum Constants {

    enum PageTitle {
        static let userList = "Users"
        static let addUser  = "Add User"
        static let editUser = "Edit User"
    }

    enum Placeholder {
        static let name  = "Enter Name"
        static let email = "Enter Email"
    }

    enum Gender {
        static let male   = "male"
        static let female = "female"
    }

    enum Status {
        static let active   = "active"
        static let inactive = "inactive"
    }

    enum Alert {
        static let emptyFields  = "Please fill in all fields"
        static let invalidEmail = "Please enter a valid email address"
    }

    enum Button {
        static let submit = "Create User"
        static let update = "Update User"
        static let cancel = "Cancel"
        static let back   = "Back"
        static let ok     = "OK"
    }
}
