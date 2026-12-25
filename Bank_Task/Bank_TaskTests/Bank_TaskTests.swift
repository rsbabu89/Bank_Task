//
//  Bank_TaskTests.swift
//  Bank_TaskTests
//
//  Created by Suresh Babu Rajendran on 24/12/26.
//

import XCTest
@testable import Bank_Task

@MainActor
final class Bank_TaskTests: XCTestCase {
    
    var session: AppSession?
    var root: RootViewModel?
    var loginVM: LoginViewModel?
    
    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
        root = RootViewModel()
        if let root {
            session = AppSession(root: root)
        }
        
        if let session {
            loginVM = LoginViewModel(session: session)
        }
        
    }
    
    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
        session = nil
        root = nil
        loginVM = nil
    }
    
    func testValidLoginSucceeds() {
        
        guard let session , let loginVM  else {
             return
        }
        
        loginVM.username = "testuser"
        loginVM.password = "Password123"
        
        loginVM.login()
        
        XCTAssertTrue(session.isAuthenticated)
        
        XCTAssertNil(loginVM.errorMessage)
        
        XCTAssertTrue(loginVM.password.isEmpty)
    }
    
    func testInvalidLoginShowsError() {
        
        guard let session , let loginVM  else {
            return
        }
        
        loginVM.username = "wronguser"
        loginVM.password = "wrongpassword"
        
        loginVM.login()
        
        XCTAssertFalse(session.isAuthenticated)
        
        XCTAssertEqual(
            loginVM.errorMessage,
            LoginError.invalidCredentials.localizedDescription
        )
    }
    
    func testEmptyUsernameShowsError() {
        
        guard let loginVM  else {
            return
        }
        
        loginVM.username = ""
        loginVM.password = "Password123"
        
        loginVM.login()
        
        XCTAssertEqual(
            loginVM.errorMessage,
            LoginError.emptyUsername.localizedDescription
        )
    }
    
}
