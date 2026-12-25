//
//  ProfileView.swift
//  Bank_Task
//
//  Created by Suresh Babu Rajendran on 25/12/26.
//

import SwiftUI

struct ProfileView: View {
    
    @ObservedObject var homeViewModel: HomeViewModel
    
    @ObservedObject var session: AppSession
    
    @AppStorage("isDarkMode")
        private var isDarkMode = false

    
    var body: some View {
        
        NavigationStack {
            
            Form {
                
                Section(AppConstants.profileSection) {
                    
                    if let customer = homeViewModel.customer {
                        
                        LabeledContent(
                            AppConstants.profileNameLbl,
                            value: customer.name
                        )
                        
                        LabeledContent(
                            AppConstants.profileUserNameLbl,
                            value: customer.username
                        )
                        
                        LabeledContent(
                            AppConstants.profileEmailLbl,
                            value: customer.email
                        )
                        
                    } else {
                        
                        Text(AppConstants.profileErrInfo)
                            .foregroundStyle(.secondary)
                    }
                }
                
                Section {
                    
                    Toggle("Dark Mode", isOn: $isDarkMode)
                    
                    Button(role: .destructive) {
                        
                        session.logout()
                        
                    } label: {
                        
                        Label(
                            AppConstants.profileLogout,
                            systemImage: AppConstants.profileImage
                        )
                    }
                    
                }
            }
            .navigationTitle(AppConstants.profileTitle)
        }
    }
}
