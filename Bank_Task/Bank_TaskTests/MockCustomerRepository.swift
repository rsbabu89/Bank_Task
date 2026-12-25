//
//  MockCustomerRepository.swift
//  Bank_TaskTests
//
//  Created by Suresh Babu Rajendran on 25/12/26.
//

import Foundation
@testable import Bank_Task

final class MockCustomerRepository: CustomerRepository {

    var result: Result<Customer, Error>

    private(set) var fetchCount = 0

    init(result: Result<Customer, Error>) {
        self.result = result
    }

    func fetchCustomer() async throws -> Customer {

        fetchCount += 1

        return try result.get()
    }
}
