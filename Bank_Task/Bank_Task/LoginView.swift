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
    
    init(session: AppSession) {
        
        _viewModel = StateObject(
            wrappedValue: LoginViewModel(session: session)
        )
    }
    
    var body: some View {
        
        NavigationStack {
            
            VStack(spacing: 24) {
                
                Spacer()
                
                Image(systemName: "building.columns.fill")
                    .font(.system(size: 65))
                    .foregroundStyle(.blue)
                
                Text("My Bank")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text("Welcome back")
                    .font(.title3)
                    .foregroundStyle(.secondary)
                
                VStack(spacing: 16) {
                    
                    TextField(
                        "Username",
                        text: $viewModel.username
                    )
                    .textContentType(.username)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .accessibilityIdentifier("usernameField")
                    
                    Divider()
                    
                    SecureField(
                        "Password",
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
                    
                    Text("Login")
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
