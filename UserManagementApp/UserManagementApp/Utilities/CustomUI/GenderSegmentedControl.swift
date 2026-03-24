//
//  GenderSegmentedControl.swift
//  UserManagementApp
//
//  Created by velanganni.anthonysamy on 24/03/26.
//

import UIKit

final class GenderSegmentedControl: UISegmentedControl {

    var selectedGender: String {
        selectedSegmentIndex == 0 ? Constants.Gender.male : Constants.Gender.female
    }

    init() {
        super.init(items: ["Male", "Female"])
        selectedSegmentIndex = 0
        backgroundColor = AppTheme.tableViewBGColor
        selectedSegmentTintColor = AppTheme.primaryColor
        setTitleTextAttributes([.foregroundColor: UIColor.white,
                                .font: UIFont.systemFont(ofSize: 14, weight: .semibold)], for: .selected)
        setTitleTextAttributes([.foregroundColor: UIColor.secondaryLabel,
                                .font: UIFont.systemFont(ofSize: 14)], for: .normal)
    }

    required init?(coder: NSCoder) { fatalError() }

    func setGender(_ gender: String) {
        selectedSegmentIndex = gender.lowercased() == Constants.Gender.male ? 0 : 1
    }
}
