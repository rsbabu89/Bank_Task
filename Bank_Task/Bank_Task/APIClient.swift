//
//  APIClient.swift
//  Bank_Task
//
//  Created by Suresh Babu Rajendran on 24/12/26.
//

import Foundation

protocol APIClient {

    func get<T: Decodable>(
        url: URL
    ) async throws -> T
}

enum APIError: LocalizedError {

    case invalidResponse
    case invalidStatusCode(Int)

    var errorDescription: String? {

        switch self {

        case .invalidResponse:
            return "Invalid server response."

        case .invalidStatusCode(let code):
            return "Server returned error \(code)."
        }
    }
}

final class URLSessionAPIClient: APIClient {

    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func get<T: Decodable>(
        url: URL
    ) async throws -> T {

        let (data, response) = try await session.data(
            from: url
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
