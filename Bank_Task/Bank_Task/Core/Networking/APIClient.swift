//
//  APIClient.swift
//  Bank_Task
//
//  Created by Suresh Babu Rajendran on 24/12/26.
//

import Foundation

protocol APIClient {

    func get<T: Decodable>(
        _ endpoint: Endpoint
    ) async throws -> T
}

enum APIError: LocalizedError {

    case invalidURL
    case invalidResponse
    case invalidStatusCode(Int)

    var errorDescription: String? {

        switch self {
        case .invalidURL:
            return AppConstants.invalidUrl
            
        case .invalidResponse:
            return AppConstants.invalidResponse

        case .invalidStatusCode(let code):
            return "\(AppConstants.invalidStatus) \(code)."
        }
    }
}

final class URLSessionAPIClient: APIClient {

    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func get<T: Decodable>(
        _ endpoint: Endpoint
    ) async throws -> T {
        
        guard let url = URL(string: endpoint.baseUrl + endpoint.path) else {
            throw APIError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = endpoint.method.rawValue

        let (data, response) = try await session.data(
            for: request
        )

        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.invalidResponse
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            throw APIError.invalidStatusCode(
                httpResponse.statusCode
            )
        }

        return try JSONDecoder().decode(
            T.self,
            from: data
        )
    }
}
