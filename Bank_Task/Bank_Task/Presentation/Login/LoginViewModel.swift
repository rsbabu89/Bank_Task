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
            return AppConstants.loginUsernameErr
            
        case .emptyPassword:
            return AppConstants.loginPasswordErr
            
        case .invalidCredentials:
            return AppConstants.loginInvalidcredErr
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
        
        guard username == AppConstants.mockUsername,
              password == AppConstants.mockPassword else {
            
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
        self.root.setRoot(screen: .main)
    }
    
    func logout() {
        isAuthenticated = false
        self.root.setRoot(screen: .signedOut)
    }
}
