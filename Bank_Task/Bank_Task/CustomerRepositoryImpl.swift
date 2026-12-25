//
//  CustomerRepositoryImpl.swift
//  Bank_Task
//
//  Created by Suresh Babu Rajendran on 24/12/26.
//

import Foundation

enum CustomerError: LocalizedError {

    case noCustomerFound

    var errorDescription: String? {
        "No customer information was found."
    }
}

final class CustomerRepositoryImpl: CustomerRepository {

    private let apiClient: any APIClient

    init(apiClient: any APIClient) {
        self.apiClient = apiClient
    }

    func fetchCustomer() async throws -> Customer {

        let url = URL(
            string: "https://jsonplaceholder.typicode.com/users"
        )!

        let customers: [Customer] = try await apiClient.get(
            url: url
        )

        guard let customer = customers.first else {
            throw CustomerError.noCustomerFound
        }

        return customer
    }
}
