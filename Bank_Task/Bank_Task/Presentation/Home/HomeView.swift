//
//  HomeView.swift
//  Bank_Task
//
//  Created by Suresh Babu Rajendran on 24/12/26.
//

import SwiftUI

struct HomeView: View {

    @ObservedObject var viewModel: HomeViewModel
    
    @State private var path = NavigationPath()
    

    var body: some View {

        NavigationStack(path: $path) {

            ScrollView {

                VStack(alignment: .leading, spacing: 20) {

                    customerSection

                    Text(AppConstants.homeAccounts)
                        .font(.title2)
                        .fontWeight(.bold)

                    ForEach(viewModel.accounts) { account in
                    
                        Button {
                            path.append(account)
                        } label: {
                            AccountCardView(account: account)
                        }
                           
                    }
                }
                .padding()
            }
            .navigationTitle(AppConstants.homeTitle)
            .navigationDestination(for: BankAccount.self, destination: { account in
                AccountDetailView(account: account)
            })
            .refreshable {

                await viewModel.loadCustomer(
                    forceRefresh: true
                )
            }
            .task {

                await viewModel.loadCustomer()
            }
        }
    }

    @ViewBuilder
    private var customerSection: some View {

        switch viewModel.state {

        case .idle, .loading:

            ProgressView(AppConstants.homeloadDesc)
                .frame(maxWidth: .infinity)
                .padding()

        case .loaded(let customer):

            VStack(alignment: .leading, spacing: 8) {

                Text("Welcome back,")
                    .foregroundStyle(.secondary)

                Text(customer.name)
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text("@\(customer.username)")
                    .foregroundStyle(.secondary)

                Text(customer.email)
                    .font(.subheadline)
            }

        case .failed(let message):

            VStack(spacing: 12) {

                Image(systemName: AppConstants.homeNetworkImage)
                    .font(.largeTitle)
                    .foregroundStyle(.red)

                Text(AppConstants.homeLoadIssue)
                    .font(.headline)

                Text(message)
                    .font(.caption)
                    .multilineTextAlignment(.center)

                Button(AppConstants.homeBtnRetryTitle) {

                    Task {

                        await viewModel.loadCustomer(
                            forceRefresh: true
                        )
                    }
                }
                .buttonStyle(.borderedProminent)
            }
            .frame(maxWidth: .infinity)
        }
    }
}
