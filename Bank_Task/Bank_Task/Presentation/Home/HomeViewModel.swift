//
//  HomeViewModel.swift
//  Bank_Task
//
//  Created by Suresh Babu Rajendran on 24/12/26.
//

import Foundation
import Combine

enum CustomerLoadState: Equatable {

    case idle
    case loading
    case loaded(Customer)
    case failed(String)
}

@MainActor
final class HomeViewModel: ObservableObject {

    @Published private(set) var state: CustomerLoadState = .idle

    let accounts = BankAccount.samples

    private let getCustomerUseCase: any GetCustomerUseCaseProtocol

    init(getCustomerUseCase: any GetCustomerUseCaseProtocol) {
        self.getCustomerUseCase = getCustomerUseCase
    }

    func loadCustomer(forceRefresh: Bool = false) async {

        if !forceRefresh {

            guard case .idle = state else {
                return
            }
        }

        state = .loading

        do {

            let customer = try await getCustomerUseCase.execute()

            state = .loaded(customer)

        } catch is CancellationError {

            state = .idle

        } catch {

            state = .failed(
                error.localizedDescription
            )
        }
    }

    var customer: Customer? {

        if case .loaded(let customer) = state {
            return customer
        }

        return nil
    }
}
