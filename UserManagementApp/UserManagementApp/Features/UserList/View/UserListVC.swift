//
//  userListVC.swift
//  UserManagementApp
//
//  Created by velanganni.anthonysamy on 24/03/26.
//

import UIKit
import Combine

final class userListVC: UIViewController {

    // MARK: - UI

    private let tableView = UITableView()

    private let addButton: UIButton = {
        let btn = UIButton(type: .system)
        let config = UIImage.SymbolConfiguration(pointSize: 22, weight: .semibold)
        btn.setImage(UIImage(systemName: "plus", withConfiguration: config), for: .normal)
        btn.tintColor = .white
        btn.backgroundColor = AppTheme.primaryColor
        btn.layer.cornerRadius = 28
        btn.layer.shadowColor = AppTheme.primaryColor.cgColor
        btn.layer.shadowOpacity = 0.40
        btn.layer.shadowOffset = CGSize(width: 0, height: 4)
        btn.layer.shadowRadius = 10
        btn.translatesAutoresizingMaskIntoConstraints = false
        return btn
    }()

    private let loadingCardView: UIView = {
        let card = UIView()
        card.backgroundColor = .systemBackground
        card.layer.cornerRadius = 16
        card.layer.shadowColor = UIColor.black.cgColor
        card.layer.shadowOpacity = 0.10
        card.layer.shadowOffset = CGSize(width: 0, height: 4)
        card.layer.shadowRadius = 8
        card.translatesAutoresizingMaskIntoConstraints = false
        card.isHidden = true
        return card
    }()

    private let loadingSpinner: UIActivityIndicatorView = {
        let ai = UIActivityIndicatorView(style: .medium)
        ai.translatesAutoresizingMaskIntoConstraints = false
        return ai
    }()

    private let loadingLabel: UILabel = {
        let label = UILabel()
        label.text = "Loading..."
        label.font = .systemFont(ofSize: 14, weight: .medium)
        label.textColor = .secondaryLabel
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let emptyLabel: UILabel = {
        let label = UILabel()
        label.text = "No users found"
        label.font = .systemFont(ofSize: 16, weight: .medium)
        label.textColor = AppTheme.primaryColor
        label.textAlignment = .center
        label.isHidden = true
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    // MARK: - Properties

    private let viewModel    = UserListVM()
    private var cancellables = Set<AnyCancellable>()

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        title = Constants.PageTitle.userList
        navigationItem.largeTitleDisplayMode = .always
        view.backgroundColor = AppTheme.tableViewBGColor
        setupTableView()
        setupAddButton()
        setupLoadingCard()
        setupEmptyLabel()
        bindViewModel()
        viewModel.loadUsers()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        AppTheme.applyPrimaryNavBar(to: navigationController)
    }

    // MARK: - Setup

    private func setupTableView() {
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.showsVerticalScrollIndicator = false
        tableView.contentInset = UIEdgeInsets(top: 8, left: 0, bottom: 88, right: 0)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(UserTableViewCell.self, forCellReuseIdentifier: UserTableViewCell.reuseID)
        view.addSubview(tableView)

        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }

    private func setupAddButton() {
        view.addSubview(addButton)
        NSLayoutConstraint.activate([
            addButton.widthAnchor.constraint(equalToConstant: 56),
            addButton.heightAnchor.constraint(equalToConstant: 56),
            addButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            addButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20)
        ])
        addButton.addTarget(self, action: #selector(addUserTapped), for: .touchUpInside)
    }

    private func setupLoadingCard() {
        loadingSpinner.color = AppTheme.primaryColor

        let loadingStack = UIStackView(arrangedSubviews: [loadingSpinner, loadingLabel])
        loadingStack.axis = .vertical
        loadingStack.alignment = .center
        loadingStack.spacing = 10
        loadingStack.translatesAutoresizingMaskIntoConstraints = false

        loadingCardView.addSubview(loadingStack)
        view.addSubview(loadingCardView)

        NSLayoutConstraint.activate([
            loadingStack.topAnchor.constraint(equalTo: loadingCardView.topAnchor, constant: 24),
            loadingStack.bottomAnchor.constraint(equalTo: loadingCardView.bottomAnchor, constant: -24),
            loadingStack.leadingAnchor.constraint(equalTo: loadingCardView.leadingAnchor, constant: 36),
            loadingStack.trailingAnchor.constraint(equalTo: loadingCardView.trailingAnchor, constant: -36),

            loadingCardView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            loadingCardView.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    private func setupEmptyLabel() {
        view.addSubview(emptyLabel)
        NSLayoutConstraint.activate([
            emptyLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            emptyLabel.topAnchor.constraint(equalTo: view.centerYAnchor, constant: 60)
        ])
    }

    // MARK: - Bindings

    private func bindViewModel() {
        viewModel.$users
            .receive(on: DispatchQueue.main)
            .sink { [weak self] users in
                self?.tableView.reloadData()
                guard let self, !self.viewModel.isLoading else { return }
                self.emptyLabel.isHidden = !users.isEmpty
            }
            .store(in: &cancellables)

        viewModel.$isLoading
            .receive(on: DispatchQueue.main)
            .sink { [weak self] loading in
                guard let self else { return }
                loadingCardView.isHidden = !loading
                if loading {
                    loadingSpinner.startAnimating()
                    emptyLabel.isHidden = true
                } else {
                    loadingSpinner.stopAnimating()
                    emptyLabel.isHidden = !viewModel.users.isEmpty
                }
            }
            .store(in: &cancellables)

        viewModel.$errorMessage
            .compactMap { $0 }
            .receive(on: DispatchQueue.main)
            .sink { [weak self] message in self?.showAlert(message: message) }
            .store(in: &cancellables)
    }

    // MARK: - Actions

    @objc private func addUserTapped() {
        let createVM = CreateUserVM()
        createVM.onUserCreated = { [weak self] user in
            self?.viewModel.insertUser(user)
        }
        let createVC = CreateUserVC(viewModel: createVM)
        let backItem = UIBarButtonItem()
        backItem.title = Constants.Button.back
        navigationItem.backBarButtonItem = backItem
        navigationController?.pushViewController(createVC, animated: true)
    }
}

// MARK: - UITableViewDataSource

extension userListVC: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.users.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard viewModel.users.indices.contains(indexPath.row),
              let cell = tableView.dequeueReusableCell(
                  withIdentifier: UserTableViewCell.reuseID,
                  for: indexPath
              ) as? UserTableViewCell
        else { return UITableViewCell() }
        cell.configure(with: viewModel.users[indexPath.row])
        return cell
    }
}

// MARK: - UITableViewDelegate

extension userListVC: UITableViewDelegate {

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        guard viewModel.users.indices.contains(indexPath.row) else { return }
        let user = viewModel.users[indexPath.row]
        let editVM = EditUserVM()
        editVM.onUserUpdated = { [weak self] updatedUser in
            self?.viewModel.replaceUser(updatedUser)
        }
        let editVC = EditUserVC(user: user, viewModel: editVM)
        let backItem = UIBarButtonItem()
        backItem.title = Constants.Button.back
        navigationItem.backBarButtonItem = backItem
        navigationController?.pushViewController(editVC, animated: true)
    }
}
