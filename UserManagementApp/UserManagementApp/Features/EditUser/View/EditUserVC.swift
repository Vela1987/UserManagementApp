//
//  EditUserVC.swift
//  UserManagementApp
//
//  Created by velanganni.anthonysamy on 24/03/26.
//

import UIKit
import Combine

final class EditUserVC: UIViewController {

    // MARK: - UI

    private let scrollView = UIScrollView()

    private let pageTitleLabel: UILabel = {
        let label = UILabel()
        label.text = Constants.PageTitle.editUser
        label.font = .systemFont(ofSize: 28, weight: .bold)
        label.textColor = .label
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let cardView: UIView = {
        let v = UIView()
        v.backgroundColor = .systemBackground
        v.layer.cornerRadius = 20
        v.layer.shadowColor   = UIColor(red: 0.31, green: 0.27, blue: 0.90, alpha: 1).cgColor
        v.layer.shadowOpacity = 0.10
        v.layer.shadowOffset  = CGSize(width: 0, height: 4)
        v.layer.shadowRadius  = 12
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private let nameField  = UITextField()
    private let emailField = UITextField()

    private let genderTitleLabel = EditUserVC.makeSectionLabel(text: "Gender")
    private let genderControl    = GenderSegmentedControl()
    private let statusTitleLabel = EditUserVC.makeSectionLabel(text: "Status")
    private let statusControl    = StatusSegmentedControl()

    private let updateButton: GradientButton = {
        let btn = GradientButton()
        btn.setTitle(Constants.Button.update, for: .normal)
        btn.layer.cornerRadius = AppTheme.buttonCornerRadius
        btn.heightAnchor.constraint(equalToConstant: 52).isActive = true
        return btn
    }()

    private let cancelButton: UIButton = {
        let btn = UIButton(type: .system)
        btn.setTitle(Constants.Button.cancel, for: .normal)
        btn.backgroundColor = UIColor.systemGray5
        btn.setTitleColor(.label, for: .normal)
        btn.titleLabel?.font = .systemFont(ofSize: 16, weight: .medium)
        btn.layer.cornerRadius = AppTheme.buttonCornerRadius
        btn.heightAnchor.constraint(equalToConstant: 50).isActive = true
        return btn
    }()

    // MARK: - Properties

    private let viewModel: EditUserVM
    private let user: User
    private var cancellables = Set<AnyCancellable>()

    // MARK: - Init

    init(user: User, viewModel: EditUserVM) {
        self.user      = user
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { fatalError() }

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = AppTheme.tableViewBGColor
        navigationItem.largeTitleDisplayMode = .never
        setupScrollView()
        setupPageTitle()
        setupCard()
        prefillFields()
        bindViewModel()
        observeKeyboard(scrollView: scrollView)
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        AppTheme.applyLightNavBar(to: navigationController)
    }

    deinit { removeKeyboardObservers() }

    // MARK: - Setup

    private func setupScrollView() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.showsVerticalScrollIndicator = false
        view.addSubview(scrollView)
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
    }

    private func setupPageTitle() {
        scrollView.addSubview(pageTitleLabel)
        NSLayoutConstraint.activate([
            pageTitleLabel.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor, constant: 20),
            pageTitleLabel.leadingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.leadingAnchor, constant: 20),
            pageTitleLabel.trailingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.trailingAnchor, constant: -20)
        ])
    }

    private func setupCard() {
        scrollView.addSubview(cardView)
        NSLayoutConstraint.activate([
            cardView.topAnchor.constraint(equalTo: pageTitleLabel.bottomAnchor, constant: 20),
            cardView.leadingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.leadingAnchor, constant: 16),
            cardView.trailingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.trailingAnchor, constant: -16),
            cardView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor, constant: -30)
        ])

        configureIconField(nameField,  placeholder: Constants.Placeholder.name,  systemImage: "person.fill")
        configureIconField(emailField, placeholder: Constants.Placeholder.email, systemImage: "envelope.fill")
        emailField.keyboardType = .emailAddress
        emailField.autocapitalizationType = .none

        genderControl.heightAnchor.constraint(equalToConstant: 42).isActive = true
        statusControl.heightAnchor.constraint(equalToConstant: 42).isActive = true

        updateButton.addTarget(self, action: #selector(updateTapped), for: .touchUpInside)
        cancelButton.addTarget(self, action: #selector(cancelTapped), for: .touchUpInside)

        let formStack = UIStackView(arrangedSubviews: [
            nameField, emailField,
            genderTitleLabel, genderControl,
            statusTitleLabel, statusControl,
            updateButton, cancelButton
        ])
        formStack.axis    = .vertical
        formStack.spacing = 14
        formStack.translatesAutoresizingMaskIntoConstraints = false
        cardView.addSubview(formStack)

        NSLayoutConstraint.activate([
            formStack.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 24),
            formStack.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -24),
            formStack.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 18),
            formStack.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -18)
        ])
    }

    private func prefillFields() {
        nameField.text  = user.name
        emailField.text = user.email
        genderControl.setGender(user.gender)
        statusControl.setStatus(user.status)
    }

    private func configureIconField(_ field: UITextField, placeholder: String, systemImage: String) {
        field.placeholder = placeholder
        field.borderStyle = .none
        field.backgroundColor = AppTheme.tableViewBGColor
        field.layer.cornerRadius = 12
        field.heightAnchor.constraint(equalToConstant: 50).isActive = true
        field.font = .systemFont(ofSize: 15)

        let iconView = UIImageView(image: UIImage(systemName: systemImage))
        iconView.tintColor = AppTheme.primaryColor
        iconView.contentMode = .scaleAspectFit
        let container = UIView(frame: CGRect(x: 0, y: 0, width: 40, height: 22))
        iconView.frame = CGRect(x: 12, y: 1, width: 18, height: 20)
        container.addSubview(iconView)
        field.leftView = container
        field.leftViewMode = .always
    }

    private static func makeSectionLabel(text: String) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = .systemFont(ofSize: 13, weight: .semibold)
        label.textColor = .secondaryLabel
        return label
    }

    // MARK: - Bindings

    private func bindViewModel() {
        viewModel.$isSubmitting
            .receive(on: DispatchQueue.main)
            .sink { [weak self] submitting in
                self?.updateButton.isEnabled = !submitting
                self?.updateButton.alpha = submitting ? 0.6 : 1.0
            }
            .store(in: &cancellables)

        viewModel.$errorMessage
            .compactMap { $0 }
            .receive(on: DispatchQueue.main)
            .sink { [weak self] message in self?.showAlert(message: message) }
            .store(in: &cancellables)

        viewModel.userUpdated
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in self?.navigationController?.popViewController(animated: true) }
            .store(in: &cancellables)
    }

    // MARK: - Actions

    @objc private func updateTapped() {
        let name  = nameField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let email = emailField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        guard !name.isEmpty, !email.isEmpty else {
            showAlert(message: Constants.Alert.emptyFields); return
        }
        guard email.isValidEmail else {
            showAlert(message: Constants.Alert.invalidEmail); return
        }
        viewModel.update(userId: user.id, name: name, email: email,
                         gender: genderControl.selectedGender,
                         status: statusControl.selectedStatus)
    }

    @objc private func cancelTapped() {
        navigationController?.popViewController(animated: true)
    }
}
