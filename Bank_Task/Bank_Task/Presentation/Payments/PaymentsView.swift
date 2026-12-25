//
//  PaymentsView.swift
//  Bank_Task
//
//  Created by Suresh Babu Rajendran on 25/12/26.
//

import SwiftUI

struct PaymentsView: View {
    
    var body: some View {
        
        NavigationStack {
            
            ContentUnavailableView(
                AppConstants.paymentTitle,
                systemImage: AppConstants.paymentImage,
                description: Text(
                    AppConstants.paymentDesc
                )
            )
            .navigationTitle(AppConstants.paymentTitle)
        }
    }
}
