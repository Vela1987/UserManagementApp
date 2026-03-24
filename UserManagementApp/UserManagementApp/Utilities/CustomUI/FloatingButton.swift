//
//  FloatingButton.swift
//  UserManagementApp
//
//  Created by velanganni.anthonysamy on 24/03/26.
//

import Foundation
import UIKit

final class FloatingButton: UIButton {

    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }

    private func setup() {
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = AppTheme.primaryColor
        tintColor = AppTheme.buttonTextColor
        setImage(UIImage(systemName: "person.badge.plus"), for: .normal)
        layer.cornerRadius = 28
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.3
        layer.shadowOffset = CGSize(width: 2, height: 2)
        layer.shadowRadius = 4
        accessibilityLabel = "Add User"
        accessibilityTraits = .button
    }
}
