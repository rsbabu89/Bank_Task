//
//  BankAccount.swift
//  Bank_Task
//
//  Created by Suresh Babu Rajendran on 24/12/26.
//

import Foundation

struct BankAccount: Identifiable, Equatable , Hashable{

    let id: UUID
    let type: String
    let maskedNumber: String
    let balance: Decimal

    init(
        id: UUID = UUID(),
        type: String,
        maskedNumber: String,
        balance: Decimal
    ) {
        self.id = id
        self.type = type
        self.maskedNumber = maskedNumber
        self.balance = balance
    }
    
    var formattedBalance: String {

        self.balance.formatted(
            .currency(code: "GBP")
        )
    }

}

extension BankAccount {

    static let samples: [BankAccount] = [

        BankAccount(
            type: "Current Account",
            maskedNumber: "**** 1234",
            balance: 5250
        ),

        BankAccount(
            type: "Savings Account",
            maskedNumber: "**** 5678",
            balance: 12750
        ),

        BankAccount(
            type: "Credit Card",
            maskedNumber: "**** 9012",
            balance: 1200
        )
    ]
}
