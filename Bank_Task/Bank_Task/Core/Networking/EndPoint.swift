//
//  EndPoint.swift
//  Bank_Task
//
//  Created by Suresh Babu Rajendran on 25/12/26.
//

import Foundation

protocol Endpoint {
    var baseUrl: String { get }
    var path: String { get }
    var method: HTTPMethod { get }
}

extension Endpoint {
    var baseUrl: String {
        AppConstants.baseURL
    }
}

enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
}
