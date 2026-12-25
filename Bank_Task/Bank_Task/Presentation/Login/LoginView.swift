//
//  LoginView.swift
//  Bank_Task
//
//  Created by Suresh Babu Rajendran on 24/12/26.
//

import Foundation
import SwiftUI

struct LoginView: View {
    
    @StateObject private var viewModel: LoginViewModel
    
    @AppStorage("isDarkMode")
        private var isDarkMode = false
    
    init(session: AppSession) {
        
        _viewModel = StateObject(
            wrappedValue: LoginViewModel(session: session)
        )
    }
    
    var body: some View {
        
        NavigationStack {
            
            VStack(spacing: 24) {
                
                Spacer()
                
                Image(systemName: AppConstants.loginImage)
                    .font(.system(size: 65))
                    .foregroundStyle(.blue)
                
                Text(AppConstants.loginText)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text(AppConstants.loginGreet)
                    .font(.title3)
                    .foregroundStyle(.secondary)
                
                VStack(spacing: 16) {
                    
                    TextField(
                        AppConstants.loginUsernamePH,
                        text: $viewModel.username
                    )
                    .textContentType(.username)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .accessibilityIdentifier("usernameField")
                    
                    Divider()
                    
                    SecureField(
                        AppConstants.loginPasswordPH,
                        text: $viewModel.password
                    )
                    .textContentType(.password)
                    .accessibilityIdentifier("passwordField")
                    
                    Divider()
                    
                    if let error = viewModel.errorMessage {
                        
                        Text(error)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .foregroundStyle(.red)
                            .font(.footnote)
                            .accessibilityIdentifier("loginError")
                    }
                }
                .textFieldStyle(.plain)
                
                Button {
                    
                    viewModel.login()
                    
                } label: {
                    
                    Text(AppConstants.loginBtnTitle)
                        .bold()
                        .frame(maxWidth: .infinity)
                        .padding()
                }
                .buttonStyle(.borderedProminent)
                .accessibilityIdentifier("loginButton")
                
                Spacer()
                
            }
            .padding()
        }
    }
}

private enum Field: Hashable {
    case username
    case password
}
