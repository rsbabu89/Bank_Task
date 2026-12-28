//
//  GetCustomerUseCase.swift
//  Bank_Task
//
//  Created by Suresh Babu Rajendran on 28/12/26.
//

import Foundation

protocol GetCustomerUseCaseProtocol {
    func execute() async throws -> Customer
}

final class GetCustomerUseCase: GetCustomerUseCaseProtocol {
    
    private let repository : any CustomerRepository
    
    init(repository: any CustomerRepository) {
        self.repository = repository
    }
    
    func execute() async throws -> Customer {
        try await repository.fetchCustomer()
    }
    
}
