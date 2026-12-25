//
//  UsersEndPoint.swift
//  Bank_Task
//
//  Created by Suresh Babu Rajendran on 25/12/26.
//

import Foundation

enum UsersEndpoint: Endpoint {
    case users
    
    var path: String {
        switch self {
        case .users: return "/users"
        }
    }
    
    var method: HTTPMethod {
        .get
    }
}

