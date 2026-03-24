//
//  SplashVC.swift
//  UserManagementApp
//
//  Created by velanganni.anthonysamy on 24/03/26.
//

import UIKit

final class SplashVC: UIViewController {

    // MARK: - Background gradient

    private let gradientLayer: CAGradientLayer = {
        let g = CAGradientLayer()
        g.colors     = AppTheme.gradientColors
        g.startPoint = CGPoint(x: 0, y: 0)
        g.endPoint   = CGPoint(x: 1, y: 1)
        return g
    }()

    // MARK: - Decorative circles

    private let topCircle: UIView = {
        let v = UIView()
        v.backgroundColor = UIColor.white.withAlphaComponent(0.08)
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private let bottomCircle: UIView = {
        let v = UIView()
        v.backgroundColor = UIColor.white.withAlphaComponent(0.06)
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    // MARK: - Icon container

    private let iconContainer: UIView = {
        let v = UIView()
        v.backgroundColor = UIColor.white.withAlphaComponent(0.20)
        v.layer.cornerRadius = 36
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private let iconImageView: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(systemName: "person.3.fill")
        iv.tintColor = .white
        iv.contentMode = .scaleAspectFit
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()

    // MARK: - Labels

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "DexianUser"
        label.font = .systemFont(ofSize: 36, weight: .bold)
        label.textColor = .white
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "User Management System"
        label.font = .systemFont(ofSize: 15, weight: .regular)
        label.textColor = UIColor.white.withAlphaComponent(0.80)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    // MARK: - Loading dots

    private let dotsStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.spacing = 8
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()

    private var dotViews: [UIView] = []

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        setupGradient()
        setupDecorativeCircles()
        setupIconContainer()
        setupLabels()
        setupLoadingDots()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        gradientLayer.frame = view.bounds
        topCircle.layer.cornerRadius    = topCircle.bounds.width / 2
        bottomCircle.layer.cornerRadius = bottomCircle.bounds.width / 2
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        animateIn()
        animateDots()
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) { [weak self] in
            self?.transitionToMainScreen()
        }
    }

    // MARK: - Setup

    private func setupGradient() {
        view.layer.insertSublayer(gradientLayer, at: 0)
    }

    private func setupDecorativeCircles() {
        view.addSubview(topCircle)
        view.addSubview(bottomCircle)
        NSLayoutConstraint.activate([
            topCircle.widthAnchor.constraint(equalToConstant: 300),
            topCircle.heightAnchor.constraint(equalToConstant: 300),
            topCircle.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: 80),
            topCircle.topAnchor.constraint(equalTo: view.topAnchor, constant: -60),

            bottomCircle.widthAnchor.constraint(equalToConstant: 260),
            bottomCircle.heightAnchor.constraint(equalToConstant: 260),
            bottomCircle.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: -80),
            bottomCircle.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: 60)
        ])
    }

    private func setupIconContainer() {
        view.addSubview(iconContainer)
        iconContainer.addSubview(iconImageView)

        NSLayoutConstraint.activate([
            iconContainer.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            iconContainer.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -80),
            iconContainer.widthAnchor.constraint(equalToConstant: 96),
            iconContainer.heightAnchor.constraint(equalToConstant: 72),

            iconImageView.centerXAnchor.constraint(equalTo: iconContainer.centerXAnchor),
            iconImageView.centerYAnchor.constraint(equalTo: iconContainer.centerYAnchor),
            iconImageView.widthAnchor.constraint(equalToConstant: 60),
            iconImageView.heightAnchor.constraint(equalToConstant: 44)
        ])
    }

    private func setupLabels() {
        view.addSubview(titleLabel)
        view.addSubview(subtitleLabel)

        NSLayoutConstraint.activate([
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            titleLabel.topAnchor.constraint(equalTo: iconContainer.bottomAnchor, constant: 20),

            subtitleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            subtitleLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8)
        ])
    }

    private func setupLoadingDots() {
        for i in 0..<3 {
            let dot = UIView()
            dot.backgroundColor = UIColor.white.withAlphaComponent(i == 0 ? 1.0 : 0.4)
            dot.layer.cornerRadius = 5
            dot.translatesAutoresizingMaskIntoConstraints = false
            dot.widthAnchor.constraint(equalToConstant: 10).isActive = true
            dot.heightAnchor.constraint(equalToConstant: 10).isActive = true
            dotsStack.addArrangedSubview(dot)
            dotViews.append(dot)
        }
        view.addSubview(dotsStack)
        NSLayoutConstraint.activate([
            dotsStack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            dotsStack.topAnchor.constraint(equalTo: subtitleLabel.bottomAnchor, constant: 48)
        ])
    }

    // MARK: - Animations

    private func animateIn() {
        let views: [UIView] = [iconContainer, titleLabel, subtitleLabel, dotsStack]
        views.forEach {
            $0.alpha = 0
            $0.transform = CGAffineTransform(translationX: 0, y: 20)
        }
        views.enumerated().forEach { index, view in
            UIView.animate(
                withDuration: 0.5,
                delay: Double(index) * 0.12,
                usingSpringWithDamping: 0.8,
                initialSpringVelocity: 0.3
            ) {
                view.alpha = 1
                view.transform = .identity
            }
        }
    }

    private func animateDots() {
        func pulse(index: Int) {
            UIView.animate(withDuration: 0.4, delay: 0, options: [.curveEaseInOut]) {
                self.dotViews[index].backgroundColor = UIColor.white.withAlphaComponent(1.0)
                self.dotViews[index].transform = CGAffineTransform(scaleX: 1.3, y: 1.3)
            } completion: { _ in
                UIView.animate(withDuration: 0.4) {
                    self.dotViews[index].backgroundColor = UIColor.white.withAlphaComponent(0.4)
                    self.dotViews[index].transform = .identity
                }
            }
        }

        var step = 0
        Timer.scheduledTimer(withTimeInterval: 0.45, repeats: true) { [weak self] timer in
            guard self != nil else { timer.invalidate(); return }
            pulse(index: step % 3)
            step += 1
        }
    }

    // MARK: - Transition

    private func transitionToMainScreen() {
        guard let window = view.window else { return }
        let userListVC = userListVC()
        let navController = UINavigationController(rootViewController: userListVC)
        navController.navigationBar.prefersLargeTitles = true
        UIView.transition(with: window, duration: 0.5, options: .transitionCrossDissolve) {
            window.rootViewController = navController
        }
    }
}
