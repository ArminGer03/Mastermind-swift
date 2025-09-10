//
//  APIClient.swift
//  Mastermind
//
//  Created by Armin on 8/17/25.
//

import Foundation

class APIClient {
    private let baseURL = "https://mastermind.darkube.app"
    
    enum APIError: Error {
        case invalidURL
        case noData
        case decodingError
        case serverError(String)
    }
    
    
    func createNewGame(completion: @escaping (Result<CreateGameResponse, Error>) -> Void) {
        guard let url = URL(string: "\(baseURL)/game") else {
            completion(.failure(APIError.invalidURL))
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let httpResponse = response as? HTTPURLResponse else {
                completion(.failure(APIError.noData))
                return
            }

            guard let data = data, !data.isEmpty else {
                if httpResponse.statusCode >= 400 {
                    completion(.failure(APIError.serverError("HTTP \(httpResponse.statusCode): empty error body")))
                } else {
                    completion(.failure(APIError.noData))
                }
                return
            }

            if httpResponse.statusCode >= 400 {
                if let apiErr = try? JSONDecoder().decode(ErrorResponse.self, from: data) {
                    completion(.failure(APIError.serverError(apiErr.error)))
                    return
                } else if let text = String(data: data, encoding: .utf8) {
                    completion(.failure(APIError.serverError("HTTP \(httpResponse.statusCode): \(text)")))
                    return
                } else {
                    completion(.failure(APIError.serverError("HTTP \(httpResponse.statusCode): <non-utf8 body>")))
                    return
                }
            }

            do {
                let gameResponse = try JSONDecoder().decode(CreateGameResponse.self, from: data)
                completion(.success(gameResponse))
            } catch {
                completion(.failure(APIError.decodingError))
            }
        }

        task.resume()
    }

    
    func makeGuess(gameId: String, guess: String, completion: @escaping (Result<GuessResponse, Error>) -> Void) {
        guard let url = URL(string: "\(baseURL)/guess") else {
            completion(.failure(APIError.invalidURL))
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let guessRequest = GuessRequest(gameId: gameId, guess: guess)
        
        do {
            let jsonData = try JSONEncoder().encode(guessRequest)
            request.httpBody = jsonData
        } catch {
            completion(.failure(error))
            return
        }
        
        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else {
                completion(.failure(APIError.noData))
                return
            }
            
            do {
                // Check if it's an error response
                if let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode >= 400 {
                    let errorResponse = try JSONDecoder().decode(ErrorResponse.self, from: data)
                    completion(.failure(APIError.serverError(errorResponse.error)))
                    return
                }
                
                let guessResponse = try JSONDecoder().decode(GuessResponse.self, from: data)
                completion(.success(guessResponse))
            } catch {
                completion(.failure(APIError.decodingError))
            }
        }
        
        task.resume()
    }
    
    
    func deleteGame(gameId: String, completion: @escaping (Result<Void, Error>) -> Void) {
        guard let url = URL(string: "\(baseURL)/game/\(gameId)") else {
            completion(.failure(APIError.invalidURL))
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "DELETE"
        
        let task = URLSession.shared.dataTask(with: request) { _, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            completion(.success(()))
        }
        
        task.resume()
    }
}

