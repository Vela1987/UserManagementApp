//
//  GradientButton.swift
//  UserManagementApp
//
//  Created by velanganni.anthonysamy on 24/03/26.
//

import UIKit

/// A UIButton that fills its background with the app gradient.
/// Gradient frame updates automatically on layout.
final class GradientButton: UIButton {

    private let gradientLayer = CAGradientLayer()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }

    private func setup() {
        gradientLayer.colors      = AppTheme.gradientColors
        gradientLayer.startPoint  = CGPoint(x: 0, y: 0.5)
        gradientLayer.endPoint    = CGPoint(x: 1, y: 0.5)
        layer.insertSublayer(gradientLayer, at: 0)

        setTitleColor(.white, for: .normal)
        titleLabel?.font = .systemFont(ofSize: 16, weight: .semibold)
        layer.shadowColor   = AppTheme.primaryColor.cgColor
        layer.shadowOpacity = 0.35
        layer.shadowOffset  = CGSize(width: 0, height: 4)
        layer.shadowRadius  = 8
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        gradientLayer.frame        = bounds
        gradientLayer.cornerRadius = layer.cornerRadius
    }
}
