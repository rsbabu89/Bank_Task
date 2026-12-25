//
//  RootView.swift
//  Bank_Task
//
//  Created by Suresh Babu Rajendran on 24/12/26.
//

import SwiftUI

struct RootView: View {
    
    let root: RootViewModel
    
    let container: AppContainer
    
    private var session: AppSession
    
    init(root: RootViewModel) {
        self.root = root
        self.session =  AppSession(root: root)
        self.container = AppContainer(root: root)
    }

    
    var body: some View {
        
        Group {
            switch root.phase {
            case .launching:
                SplashView()
            case .signedIn , .signedOut:
                LoginView(session: session)
            case .main:
                MainTabView(
                    repository: container.customerRepository,
                    session: session
                )
            }
        }
        .animation(
            .easeInOut(duration: 0.3),
            value: root.phase
        )
        .task {
            try? await Task.sleep(for: .seconds(2))
            root.changeScreen(screen: .signedIn)
        }
        
    }
}

struct SplashView: View {

    var body: some View {

        ZStack {

            Color.blue
                .ignoresSafeArea()

            VStack(spacing: 20) {

                Image(systemName: "building.columns.fill")
                    .font(.system(size: 80))
                    .foregroundStyle(.white)

                Text("My Bank")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundStyle(.white)

                ProgressView()
                    .tint(.white)
            }
            .accessibilityElement(children: .combine)
            .accessibilityLabel("My Bank")
        }
    }
}

//#Preview {
//    RootView(root: RootViewModel())
//}

