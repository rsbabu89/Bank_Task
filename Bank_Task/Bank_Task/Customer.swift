//
//  Customer.swift
//  Bank_Task
//
//  Created by Suresh Babu Rajendran on 24/12/26.
//

import Foundation

struct Customer: Codable, Identifiable, Equatable {

    let id: Int
    let name: String
    let username: String
    let email: String
}
