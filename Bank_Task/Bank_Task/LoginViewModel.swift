//
//  LoginViewModel.swift
//  Bank_Task
//
//  Created by Suresh Babu Rajendran on 24/12/26.
//

import Foundation
import Combine

enum LoginError: LocalizedError, Equatable {

    case emptyUsername
    case emptyPassword
    case invalidCredentials

    var errorDescription: String? {

        switch self {

        case .emptyUsername:
            return "Please enter your username."

        case .emptyPassword:
            return "Please enter your password."

        case .invalidCredentials:
            return "Invalid username or password."
        }
    }
}

@MainActor
final class LoginViewModel: ObservableObject {

    @Published var username = ""
    @Published var password = ""

    @Published private(set) var errorMessage: String?

    private let session: AppSession

    init(session: AppSession) {
        self.session = session
    }

    func login() {

        errorMessage = nil

        let username = username.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !username.isEmpty else {
            errorMessage = LoginError.emptyUsername.localizedDescription
            return
        }

        guard !password.isEmpty else {
            errorMessage = LoginError.emptyPassword.localizedDescription
            return
        }

        guard username == "testuser",
              password == "Password123" else {

            errorMessage = LoginError.invalidCredentials.localizedDescription
            return
        }

        password = ""

        session.login()
    }
}

@MainActor
final class AppSession: ObservableObject {

    @Published private(set) var isAuthenticated = false
    
    private let root: RootViewModel
    
    init(root: RootViewModel) {
        self.root = root
    }

    func login() {
        isAuthenticated = true
        self.root.changeScreen(screen: .main)
    }

    func logout() {
        isAuthenticated = false
        self.root.changeScreen(screen: .signedOut)
    }
}
