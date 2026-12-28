//
//  Customer.swift
//  Bank_Task
//
//  Created by Suresh Babu Rajendran on 24/12/26.
//

import Foundation

struct CustomerDTO: Decodable {

    let id: Int
    let name: String
    let username: String
    let email: String
}

extension CustomerDTO {
    
    func toDomain() -> Customer {
        
        Customer(id: id, name: name, username: username, email: email)
    }
}
