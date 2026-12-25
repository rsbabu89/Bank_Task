//
//  Splash.swift
//  Bank_Task
//
//  Created by Suresh Babu Rajendran on 25/12/26.
//

import SwiftUI

struct SplashView: View {
    
    var body: some View {
        
        ZStack {
            
            Color.blue
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                
                Image(systemName: AppConstants.splashImage)
                    .font(.system(size: 80))
                    .foregroundStyle(.white)
                
                Text(AppConstants.splashText)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundStyle(.white)
                
                ProgressView()
                    .tint(.white)
            }
            .accessibilityElement(children: .combine)
            .accessibilityLabel(AppConstants.splashText)
        }
    }
}

