//
//  MainTabView.swift
//  Bank_Task
//
//  Created by Suresh Babu Rajendran on 24/12/26.
//

import SwiftUI

struct MainTabView: View {

    @StateObject private var homeViewModel: HomeViewModel

    @ObservedObject var session: AppSession

    init(
        repository: any CustomerRepository,
        session: AppSession
    ) {

        self.session = session

        _homeViewModel = StateObject(
            wrappedValue: HomeViewModel(
                repository: repository
            )
        )
    }

    var body: some View {

        TabView {

            HomeView(viewModel: homeViewModel)
                .tabItem {

                    Label(
                        "Home",
                        systemImage: "house.fill"
                    )
                }

            PaymentsView()
                .tabItem {

                    Label(
                        "Payments",
                        systemImage: "arrow.left.arrow.right"
                    )
                }

            CardsView()
                .tabItem {

                    Label(
                        "Cards",
                        systemImage: "creditcard.fill"
                    )
                }

            ProfileView(
                homeViewModel: homeViewModel,
                session: session
            )
            .tabItem {

                Label(
                    "Profile",
                    systemImage: "person.fill"
                )
            }
        }
        .tint(.blue)
    }
}
