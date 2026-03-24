//
//  UserTableViewCell.swift
//  UserManagementApp
//
//  Created by velanganni.anthonysamy on 24/03/26.
//

import UIKit

final class UserTableViewCell: UITableViewCell {

    static let reuseID = "UserTableViewCell"

    // MARK: - Card

    private let cardView: UIView = {
        let view = UIView()
        view.backgroundColor = .systemBackground
        view.layer.cornerRadius = 16
        view.layer.shadowColor = UIColor(red: 0.31, green: 0.27, blue: 0.90, alpha: 1).cgColor
        view.layer.shadowOpacity = 0.08
        view.layer.shadowOffset = CGSize(width: 0, height: 3)
        view.layer.shadowRadius = 8
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    // MARK: - Avatar

    private let avatarContainer: UIView = {
        let v = UIView()
        v.layer.cornerRadius = 26
        v.layer.masksToBounds = true
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private let avatarGradient: CAGradientLayer = {
        let g = CAGradientLayer()
        g.colors     = AppTheme.gradientColors
        g.startPoint = CGPoint(x: 0, y: 0)
        g.endPoint   = CGPoint(x: 1, y: 1)
        return g
    }()

    private let initialsLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 17, weight: .bold)
        label.textColor = .white
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    // MARK: - Info

    private let nameLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 15, weight: .semibold)
        label.textColor = .label
        label.numberOfLines = 1
        return label
    }()

    private let emailLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 13)
        label.textColor = .secondaryLabel
        label.numberOfLines = 1
        return label
    }()

    private let genderIconView: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(systemName: "person.fill")
        iv.tintColor = .tertiaryLabel
        iv.contentMode = .scaleAspectFit
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()

    private let genderLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12)
        label.textColor = .tertiaryLabel
        label.numberOfLines = 1
        return label
    }()

    // MARK: - Status badge (right side, centered independently)

    private let statusBadge: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 11, weight: .semibold)
        label.textAlignment = .center
        label.layer.cornerRadius = 8
        label.layer.masksToBounds = true
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    // MARK: - Chevron (right of badge, centered independently)

    private let chevron: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(
            systemName: "chevron.right",
            withConfiguration: UIImage.SymbolConfiguration(pointSize: 11, weight: .semibold)
        )
        iv.tintColor = .tertiaryLabel
        iv.contentMode = .scaleAspectFit
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()

    // MARK: - Init

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setup()
    }

    required init?(coder: NSCoder) { fatalError() }

    override func layoutSubviews() {
        super.layoutSubviews()
        avatarGradient.frame = avatarContainer.bounds
    }

    // MARK: - Setup

    private func setup() {
        backgroundColor = .clear
        selectionStyle  = .none
        contentView.addSubview(cardView)

        // Avatar
        avatarContainer.layer.insertSublayer(avatarGradient, at: 0)
        avatarContainer.addSubview(initialsLabel)

        // Gender row
        let genderStack = UIStackView(arrangedSubviews: [genderIconView, genderLabel])
        genderStack.axis      = .horizontal
        genderStack.spacing   = 4
        genderStack.alignment = .center

        // Info column
        let infoStack = UIStackView(arrangedSubviews: [nameLabel, emailLabel, genderStack])
        infoStack.axis    = .vertical
        infoStack.spacing = 3
        infoStack.translatesAutoresizingMaskIntoConstraints = false

        cardView.addSubview(avatarContainer)
        cardView.addSubview(infoStack)
        // Badge and chevron added directly (not in a shared stack)
        cardView.addSubview(statusBadge)
        cardView.addSubview(chevron)

        NSLayoutConstraint.activate([
            // Card
            cardView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 6),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -6),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),

            // Avatar — fixed size, centered in card
            avatarContainer.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 14),
            avatarContainer.centerYAnchor.constraint(equalTo: cardView.centerYAnchor),
            avatarContainer.widthAnchor.constraint(equalToConstant: 52),
            avatarContainer.heightAnchor.constraint(equalToConstant: 52),

            initialsLabel.centerXAnchor.constraint(equalTo: avatarContainer.centerXAnchor),
            initialsLabel.centerYAnchor.constraint(equalTo: avatarContainer.centerYAnchor),

            // Chevron — pinned to trailing, centered in card
            chevron.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -14),
            chevron.centerYAnchor.constraint(equalTo: cardView.centerYAnchor),
            chevron.widthAnchor.constraint(equalToConstant: 10),
            chevron.heightAnchor.constraint(equalToConstant: 14),

            // Status badge — to the left of chevron, centered in card
            statusBadge.trailingAnchor.constraint(equalTo: chevron.leadingAnchor, constant: -8),
            statusBadge.centerYAnchor.constraint(equalTo: cardView.centerYAnchor),
            statusBadge.widthAnchor.constraint(equalToConstant: 72),
            statusBadge.heightAnchor.constraint(equalToConstant: 24),

            // Info — fills space between avatar and badge
            infoStack.leadingAnchor.constraint(equalTo: avatarContainer.trailingAnchor, constant: 12),
            infoStack.trailingAnchor.constraint(equalTo: statusBadge.leadingAnchor, constant: -8),
            infoStack.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 14),
            infoStack.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -14),

            genderIconView.widthAnchor.constraint(equalToConstant: 13),
            genderIconView.heightAnchor.constraint(equalToConstant: 13)
        ])
    }

    // MARK: - Configure

    func configure(with user: User) {
        initialsLabel.text = initials(from: user.name)
        nameLabel.text     = user.name
        emailLabel.text    = user.email
        genderLabel.text   = user.gender.capitalized

        let isActive = user.status.lowercased() == "active"
        statusBadge.text            = isActive ? "Active" : "Inactive"
        statusBadge.textColor       = isActive
            ? UIColor(red: 0.07, green: 0.58, blue: 0.36, alpha: 1)
            : UIColor(red: 0.80, green: 0.17, blue: 0.17, alpha: 1)
        statusBadge.backgroundColor = isActive
            ? UIColor(red: 0.07, green: 0.58, blue: 0.36, alpha: 0.12)
            : UIColor(red: 0.80, green: 0.17, blue: 0.17, alpha: 0.10)
    }

    // MARK: - Helpers

    private func initials(from name: String) -> String {
        name.split(separator: " ").prefix(2)
            .compactMap { $0.first.map { String($0) } }
            .joined()
            .uppercased()
    }
}
