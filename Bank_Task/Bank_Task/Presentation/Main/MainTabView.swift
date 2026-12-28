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
        cutomerUseCase: any GetCustomerUseCaseProtocol,
        session: AppSession
    ) {
        
        self.session = session
        
        _homeViewModel = StateObject(
            wrappedValue: HomeViewModel(
                getCustomerUseCase: cutomerUseCase
            )
        )
    }
    
    var body: some View {
        
        TabView {
            
            HomeView(viewModel: homeViewModel)
                .tabItem {
                    
                    Label(
                        AppConstants.tabTitle1,
                        systemImage: AppConstants.tabImage1
                    )
                }
            
            PaymentsView()
                .tabItem {
                    
                    Label(
                        AppConstants.tabTitle2,
                        systemImage: AppConstants.tabImage2
                    )
                }
            
            CardsView()
                .tabItem {
                    
                    Label(
                        AppConstants.tabTitle3,
                        systemImage: AppConstants.tabImage3
                    )
                }
            
            ProfileView(
                homeViewModel: homeViewModel,
                session: session
            )
            .tabItem {
                
                Label(
                    AppConstants.tabTitle4,
                    systemImage: AppConstants.tabImage4
                )
            }
        }
        .tint(.blue)
    }
}
