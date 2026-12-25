//
//  AccountDetailView.swift
//  Bank_Task
//
//  Created by Suresh Babu Rajendran on 25/12/26.
//

import Foundation
import SwiftUI

struct AccountDetailView: View {
    
    let account: BankAccount
    
    var body: some View {
        List {
            LabeledContent("Account Type", value: account.type)
            LabeledContent("Account Number", value: account.maskedNumber)
            LabeledContent("Available Balance", value: account.formattedBalance)
        }.navigationTitle(account.type)
        
    }
}
