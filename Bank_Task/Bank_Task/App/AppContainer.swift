//
//  AppContainer.swift
//  Bank_Task
//
//  Created by Suresh Babu Rajendran on 25/12/26.
//

import Foundation

@MainActor
final class AppContainer {

    let session: AppSession

    let customerRepository: any CustomerRepository
    
    let customerUsecase: any GetCustomerUseCaseProtocol

    init(root: RootViewModel) {

        session = AppSession(root: root)

        let apiClient = URLSessionAPIClient()

        customerRepository = CustomerRepositoryImpl(
            apiClient: apiClient
        )
        
        customerUsecase = GetCustomerUseCase(repository: customerRepository)
        
    }
}
