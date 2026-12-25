//
//  AppConstants.swift
//  Bank_Task
//
//  Created by Suresh Babu Rajendran on 25/12/26.
//

import Foundation

struct AppConstants {
    static let baseURL = "https://jsonplaceholder.typicode.com"
    static let invalidUrl = "Invalid URL."
    static let invalidResponse = "Invalid server response."
    static let invalidStatus = "Server returned error"
    static let errorDesc = "No customer information was found."
    static let mockUsername = "testuser"
    static let mockPassword = "Password123"
    
    // tab related
    static let tabTitle1 = "Home"
    static let tabTitle2 = "Payments"
    static let tabTitle3 = "Cards"
    static let tabTitle4 = "Profile"
    static let tabImage1 = "house.fill"
    static let tabImage2 = "arrow.left.arrow.right"
    static let tabImage3 = "creditcard.fill"
    static let tabImage4 = "person.fill"
    
    //splash related
    static let splashText = "My Bank"
    static let splashImage = "building.columns.fill"
    
    //profile related
    static let profileTitle = "Profile"
    static let profileSection = "Customer Information"
    static let profileNameLbl = "Name"
    static let profileUserNameLbl = "Username"
    static let profileEmailLbl = "Email"
    static let profileErrInfo = "Customer information unavailable"
    static let profileLogout = "Logout"
    static let profileImage = "rectangle.portrait.and.arrow.right"
    
    //profile
    static let paymentTitle = "Payments"
    static let paymentImage = "arrow.left.arrow.right"
    static let paymentDesc =  "Payment services are coming soon."
    
    
    //Login
    static let loginImage = "building.columns.fill"
    static let loginText = "My Bank"
    static let loginGreet = "Welcome back"
    static let loginUsernamePH = "Username"
    static let loginPasswordPH = "Password"
    static let loginBtnTitle = "Login"
    
    
    //Login Error
    static let loginUsernameErr = "Please enter your username."
    static let loginPasswordErr = "Please enter your password."
    static let loginInvalidcredErr = "Invalid username or password."
    
    //card view
    static let cardViewTitle = "Cards"
    static let cardViewImage = "creditcard"
    static let cardViewDesc =  "Card management is coming soon."
    
    //Home view
    static let homeTitle = "Home"
    static let homeAccounts = "Your Accounts"
    static let homeloadDesc =  "Loading customer information..."
    static let homeGreet = "Welcome back,"
    static let homeNetworkImage = "wifi.exclamationmark"
    static let homeLoadIssue = "Unable to load customer"
    static let homeBtnRetryTitle = "Retry"
    
    
}
