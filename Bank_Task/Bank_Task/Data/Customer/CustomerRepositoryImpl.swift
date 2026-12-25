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
        AppConstants.errorDesc
    }
}

final class CustomerRepositoryImpl: CustomerRepository {

    private let apiClient: any APIClient

    init(apiClient: any APIClient) {
        self.apiClient = apiClient
    }

    func fetchCustomer() async throws -> Customer {

        let customers: [Customer] = try await apiClient.get(UsersEndpoint.users)

        guard let customer = customers.first else {
            throw CustomerError.noCustomerFound
        }

        return customer
    }
}
