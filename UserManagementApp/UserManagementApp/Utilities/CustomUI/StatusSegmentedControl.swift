//
//  StatusSegmentedControl.swift
//  UserManagementApp
//
//  Created by velanganni.anthonysamy on 24/03/26.
//

import UIKit

final class StatusSegmentedControl: UISegmentedControl {

    var selectedStatus: String {
        selectedSegmentIndex == 0 ? Constants.Status.active : Constants.Status.inactive
    }

    init() {
        super.init(items: ["Active", "Inactive"])
        selectedSegmentIndex = 0
        backgroundColor = AppTheme.tableViewBGColor
        selectedSegmentTintColor = AppTheme.primaryColor
        setTitleTextAttributes([.foregroundColor: UIColor.white,
                                .font: UIFont.systemFont(ofSize: 14, weight: .semibold)], for: .selected)
        setTitleTextAttributes([.foregroundColor: UIColor.secondaryLabel,
                                .font: UIFont.systemFont(ofSize: 14)], for: .normal)
    }

    required init?(coder: NSCoder) { fatalError() }

    func setStatus(_ status: String) {
        selectedSegmentIndex = status.lowercased() == Constants.Status.active ? 0 : 1
    }
}
