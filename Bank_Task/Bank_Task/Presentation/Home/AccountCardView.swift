//
//  AccountCardView.swift
//  Bank_Task
//
//  Created by Suresh Babu Rajendran on 24/12/26.
//

import SwiftUI

struct AccountCardView: View {
    
    let account: BankAccount
    
    
    var body: some View {
        
        VStack(alignment: .leading, spacing: 14) {
            
            HStack {
                
                Image(systemName: "creditcard.fill")
                    .foregroundStyle(.blue)
                
                Text(account.type)
                    .font(.headline)
                
                Spacer()
            }
            
            Text(account.maskedNumber)
                .font(.subheadline)
                .foregroundStyle(.secondary)
            
            Text("Available Balance")
                .font(.caption)
                .foregroundStyle(.secondary)
            
            Text(account.formattedBalance)
                .font(.title2)
                .fontWeight(.bold)
                .accessibilityLabel(
                    "\(account.type), available balance \(account.formattedBalance)"
                )
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            Color(.secondarySystemBackground)
        )
        .clipShape(
            RoundedRectangle(cornerRadius: 16)
        )
    }
}
