//
//  OpenTriviaAPIService.swift
//  open-trivia-ios
//
//  Created by Josua Friederichs on 13.05.25.
//

import Foundation

struct OpenTriviaAPIService {
    static let shared = OpenTriviaAPIService()
    private let baseURL = "https://opentdb.com/api.php"

    func fetchQuestions(_ amount: Int = 10) async throws -> [OpenTriviaQuestion]
    {
        guard let url = URL(string: "\(baseURL)?amount=\(amount)")
        else {
            throw OpenTriviaError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
            throw OpenTriviaError.invalidResponse
        }
        
        do {
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            return try decoder.decode(OpenTriviaResults.self, from: data).results
        } catch {
            throw OpenTriviaError.invalidData
        }
    }
}

enum OpenTriviaError: Error {
    case invalidResponse
    case invalidURL
    case invalidData
}
