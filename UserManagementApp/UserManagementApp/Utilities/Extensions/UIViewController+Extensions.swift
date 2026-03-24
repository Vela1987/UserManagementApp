//
//  UIViewController+Extensions.swift
//  UserManagementApp
//
//  Created by velanganni.anthonysamy on 24/03/26.
//

import UIKit

extension UIViewController {

    func showAlert(message: String, title: String = "Alert", completion: (() -> Void)? = nil) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: Constants.Button.ok, style: .default) { _ in completion?() })
        present(alert, animated: true)
    }

    func observeKeyboard(scrollView: UIScrollView) {
        NotificationCenter.default.addObserver(
            forName: UIResponder.keyboardWillShowNotification,
            object: nil,
            queue: .main
        ) { [weak scrollView] notification in
            guard let frame = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect else { return }
            scrollView?.contentInset.bottom = frame.height + 20
        }

        NotificationCenter.default.addObserver(
            forName: UIResponder.keyboardWillHideNotification,
            object: nil,
            queue: .main
        ) { [weak scrollView] _ in
            scrollView?.contentInset.bottom = 0
        }
    }

    func removeKeyboardObservers() {
        NotificationCenter.default.removeObserver(self, name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.removeObserver(self, name: UIResponder.keyboardWillHideNotification, object: nil)
    }
}
