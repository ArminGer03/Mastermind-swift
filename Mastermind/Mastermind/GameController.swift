//
//  GameController.swift
//  Mastermind
//
//  Created by Armin on 8/17/25.
//

import Foundation

class GameController {
    private let apiClient = APIClient()
    private let gameState = GameState()
    private let semaphore = DispatchSemaphore(value: 0)
    
    func startNewGame() {
        print("Creating new game...")
        
        apiClient.createNewGame { [weak self] result in
            switch result {
            case .success(let response):
                self?.gameState.reset()
                self?.gameState.currentGameId = response.gameId
                print("New game started! Game ID: \(response.gameId)")
                print("Try to guess the 4-digit code (digits 1-6)\n")
            case .failure(let error):
                print("Error creating game: \(error.localizedDescription)")
            }
            self?.semaphore.signal()
        }
        
        semaphore.wait()
    }
    
    func makeGuess(_ guess: String) {
        guard let gameId = gameState.currentGameId else {
            print("No active game. Start a new game first!")
            return
        }
        
        // Validate guess
        let validation = Validator.validateGuess(guess)
        guard validation.isValid else {
            print("Invalid guess: \(validation.message)")
            return
        }
        
        apiClient.makeGuess(gameId: gameId, guess: guess) { [weak self] result in
            switch result {
            case .success(let response):
                self?.gameState.attemptCount += 1
                self?.gameState.guessHistory.append((guess: guess, black: response.black, white: response.white))
                
                print("\nGuess #\(self?.gameState.attemptCount ?? 0): \(guess)")
                print("Result: \(response.black) Black (correct position), \(response.white) White (wrong position)")
                
                if response.black == 4 {
                    print("\n🎉 Congratulations! You've cracked the code!")
                    print("Total attempts: \(self?.gameState.attemptCount ?? 0)")
                    self?.gameState.reset()
                }
                
            case .failure(let error):
                print("Error making guess: \(error.localizedDescription)")
            }
            self?.semaphore.signal()
        }
        
        semaphore.wait()
    }
    
    func showHistory() {
        guard !gameState.guessHistory.isEmpty else {
            print("No guesses made yet in this game.")
            return
        }
        
        print("\nGuess History:")
        print("═══════════════════════════════")
        for (index, entry) in gameState.guessHistory.enumerated() {
            print("Attempt #\(index + 1): \(entry.guess) → B:\(entry.black) W:\(entry.white)")
        }
        print("═══════════════════════════════\n")
    }
    
    func endCurrentGame() {
        guard let gameId = gameState.currentGameId else {
            return
        }
        
        apiClient.deleteGame(gameId: gameId) { [weak self] result in
            switch result {
            case .success:
                print("Game ended.")
            case .failure(let error):
                print("Error ending game: \(error.localizedDescription)")
            }
            self?.semaphore.signal()
        }
        
        semaphore.wait()
        gameState.reset()
    }
}

