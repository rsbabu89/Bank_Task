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

    var body: some View {

        NavigationStack {

            Form {

                Section("Customer Information") {

                    if let customer = homeViewModel.customer {

                        LabeledContent(
                            "Name",
                            value: customer.name
                        )

                        LabeledContent(
                            "Username",
                            value: customer.username
                        )

                        LabeledContent(
                            "Email",
                            value: customer.email
                        )

                    } else {

                        Text("Customer information unavailable")
                            .foregroundStyle(.secondary)
                    }
                }

                Section {

                    Button(role: .destructive) {

                        session.logout()

                    } label: {

                        Label(
                            "Logout",
                            systemImage: "rectangle.portrait.and.arrow.right"
                        )
                    }
                }
            }
            .navigationTitle("Profile")
        }
    }
}
