//
//  Bank_TaskUITests.swift
//  Bank_TaskUITests
//
//  Created by Suresh Babu Rajendran on 24/12/26.
//

import XCTest

final class Bank_TaskUITests: XCTestCase {
    
    func testSuccessfulLoginShowsHome() {
        
        let app = XCUIApplication()
        
        app.launch()
        
        let username = app.textFields["usernameField"]
        
        let password = app.secureTextFields["passwordField"]
        
        username.tap()
        username.typeText("testuser")
        
        password.tap()
        password.typeText("Password123")
        
        app.buttons["loginButton"].tap()
        
        XCTAssertTrue(
            app.staticTexts["Your Accounts"]
                .waitForExistence(timeout: 5)
        )
    }
}
