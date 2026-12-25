//
//  CustomerRepository.swift
//  Bank_Task
//
//  Created by Suresh Babu Rajendran on 24/12/26.
//

import Foundation

protocol CustomerRepository {

    func fetchCustomer() async throws -> Customer
}
