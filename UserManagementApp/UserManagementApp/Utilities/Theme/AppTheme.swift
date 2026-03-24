//
//  AppTheme.swift
//  UserManagementApp
//
//  Created by velanganni.anthonysamy on 24/03/26.
//

import UIKit

enum AppTheme {

    // MARK: - Brand Colors
    /// #4F46E5 — Indigo-600
    static let primaryColor  = UIColor(red: 0.310, green: 0.275, blue: 0.898, alpha: 1)
    /// #7C3AED — Violet-600
    static let accentColor   = UIColor(red: 0.486, green: 0.227, blue: 0.929, alpha: 1)

    // MARK: - Backgrounds
    static let backgroundColor   = UIColor(red: 0.973, green: 0.973, blue: 0.980, alpha: 1) // #F8F8FA
    static let tableViewBGColor  = UIColor(red: 0.937, green: 0.941, blue: 0.961, alpha: 1) // #EFF0F5

    // MARK: - UI Tokens
    static let cardColor          = UIColor.white
    static let borderColor        = UIColor(red: 0.878, green: 0.882, blue: 0.922, alpha: 1) // #E0E1EB
    static let buttonTextColor    = UIColor.white
    static let buttonCornerRadius: CGFloat = 12

    // MARK: - Gradient
    static let gradientColors: [CGColor] = [
        UIColor(red: 0.310, green: 0.275, blue: 0.898, alpha: 1).cgColor,
        UIColor(red: 0.486, green: 0.227, blue: 0.929, alpha: 1).cgColor
    ]

    // MARK: - Nav Bar Helpers

    static func applyPrimaryNavBar(to navigationController: UINavigationController?) {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = primaryColor
        appearance.titleTextAttributes = [.foregroundColor: UIColor.white]
        appearance.largeTitleTextAttributes = [
            .foregroundColor: UIColor.white,
            .font: UIFont.systemFont(ofSize: 34, weight: .bold)
        ]
        appearance.shadowColor = .clear
        navigationController?.navigationBar.standardAppearance   = appearance
        navigationController?.navigationBar.scrollEdgeAppearance = appearance
        navigationController?.navigationBar.compactAppearance    = appearance
        navigationController?.navigationBar.tintColor = .white
    }

    static func applyLightNavBar(to navigationController: UINavigationController?) {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithTransparentBackground()
        appearance.titleTextAttributes      = [.foregroundColor: UIColor.label]
        appearance.largeTitleTextAttributes = [.foregroundColor: UIColor.label]
        navigationController?.navigationBar.standardAppearance   = appearance
        navigationController?.navigationBar.scrollEdgeAppearance = appearance
        navigationController?.navigationBar.compactAppearance    = appearance
        navigationController?.navigationBar.tintColor = primaryColor
    }
}
