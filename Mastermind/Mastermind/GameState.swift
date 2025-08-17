//
//  GameState.swift
//  Mastermind
//
//  Created by Armin on 8/17/25.
//

import Foundation

// MARK: - API Response Models
struct CreateGameResponse: Codable {
    let gameId: String
    
    enum CodingKeys: String, CodingKey {
        case gameId = "game_id"
    }
}

struct GuessRequest: Codable {
    let gameId: String
    let guess: String
    
    enum CodingKeys: String, CodingKey {
        case gameId = "game_id"
        case guess
    }
}

struct GuessResponse: Codable {
    let black: Int
    let white: Int
}

struct ErrorResponse: Codable {
    let error: String
}

// MARK: - Game State
class GameState {
    var currentGameId: String?
    var guessHistory: [(guess: String, black: Int, white: Int)] = []
    var attemptCount: Int = 0
    
    func reset() {
        currentGameId = nil
        guessHistory.removeAll()
        attemptCount = 0
    }
}
