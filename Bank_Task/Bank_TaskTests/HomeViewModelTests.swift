//
//  HomeViewModelTests.swift
//  Bank_TaskTests
//
//  Created by Suresh Babu Rajendran on 25/12/26.
//
import XCTest
@testable import Bank_Task

@MainActor
final class HomeViewModelTests: XCTestCase {

    func testCustomerFetchSuccess() async {

        let customer = Customer(
            id: 1,
            name: "Test Customer",
            username: "testcustomer",
            email: "test@example.com"
        )

        let repository = MockCustomerRepository(
            result: .success(customer)
        )
        
        let useCase = GetCustomerUseCase(repository: repository)

        let viewModel = HomeViewModel(
            getCustomerUseCase: useCase
        )
        
        await viewModel.loadCustomer()

        XCTAssertEqual(
            viewModel.state,
            .loaded(customer)
        )

        XCTAssertEqual(
            viewModel.customer,
            customer
        )
    }

    func testCustomerFetchFailure() async {

        let repository = MockCustomerRepository(
            result: .failure(APIError.invalidResponse)
        )

        let useCase = GetCustomerUseCase(repository: repository)

        let viewModel = HomeViewModel(
            getCustomerUseCase: useCase
        )

        await viewModel.loadCustomer()

        guard case .failed(let message) = viewModel.state else {

            XCTFail("Expected failed state")
            return
        }

        XCTAssertEqual(
            message,
            APIError.invalidResponse.localizedDescription
        )
    }

    func testCustomerIsNotFetchedAgain() async {

        let customer = Customer(
            id: 1,
            name: "Test Customer",
            username: "testcustomer",
            email: "test@example.com"
        )

        let repository = MockCustomerRepository(
            result: .success(customer)
        )

        let useCase = GetCustomerUseCase(repository: repository)

        let viewModel = HomeViewModel(
            getCustomerUseCase: useCase
        )

        await viewModel.loadCustomer()


        XCTAssertEqual(
            repository.fetchCount,
            1
        )
    }
}
