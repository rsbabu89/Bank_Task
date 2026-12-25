//
//  HomeView.swift
//  Bank_Task
//
//  Created by Suresh Babu Rajendran on 24/12/26.
//

import SwiftUI

struct HomeView: View {

    @ObservedObject var viewModel: HomeViewModel

    var body: some View {

        NavigationStack {

            ScrollView {

                VStack(alignment: .leading, spacing: 20) {

                    customerSection

                    Text("Your Accounts")
                        .font(.title2)
                        .fontWeight(.bold)

                    ForEach(viewModel.accounts) { account in

                        AccountCardView(account: account)
                    }
                }
                .padding()
            }
            .navigationTitle("Home")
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

            ProgressView("Loading customer information...")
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

                Image(systemName: "wifi.exclamationmark")
                    .font(.largeTitle)
                    .foregroundStyle(.red)

                Text("Unable to load customer")
                    .font(.headline)

                Text(message)
                    .font(.caption)
                    .multilineTextAlignment(.center)

                Button("Retry") {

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
