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
    
    func startNewGame() -> Bool {
        print("\nCreating new game...")
        var success = false
        
        apiClient.createNewGame { [weak self] result in
            switch result {
            case .success(let response):
                self?.gameState.reset()
                self?.gameState.currentGameId = response.gameId
                print("New game started! Game ID: \(response.gameId)")
                print("\nYou are now in guessing mode.")
                print("Enter a 4-digit code (1-6) or 'menu' to return to main menu\n")
                success = true
            case .failure(let error):
                print("Error creating game: \(error.localizedDescription)")
                success = false
            }
            self?.semaphore.signal()
        }
        
        semaphore.wait()
        return success
    }
    
    func playGame() {
        guard gameState.currentGameId != nil else {
            print("No active game.")
            return
        }
        
        var gameActive = true
        
        while gameActive {
            print("Enter guess (or 'menu' or 'exit'): ", terminator: "")
            
            if let input = readLine()?.trimmingCharacters(in: .whitespacesAndNewlines) {
                if input.lowercased() == "menu" {
                    endCurrentGame()
                    gameActive = false
                    continue
                }
                
                if input.lowercased() == "exit" {
                    endCurrentGame()
                    exit(0)
                }
                
                // Validate guess
                let validation = Validator.validateGuess(input)
                guard validation.isValid else {
                    print("Invalid guess: \(validation.message)")
                    continue
                }
                
                // Make the guess
                makeGuess(input) { won in
                    if won {
                        gameActive = false
                    }
                }
            }
        }
    }
    
    private func makeGuess(_ guess: String, completion: @escaping (Bool) -> Void) {
        guard let gameId = gameState.currentGameId else {
            print("No active game.")
            completion(false)
            return
        }
        
        apiClient.makeGuess(gameId: gameId, guess: guess) { [weak self] result in
            switch result {
            case .success(let response):
                self?.gameState.attemptCount += 1
                
                print("\nGuess #\(self?.gameState.attemptCount ?? 0): \(guess)")
                print("Result: \(response.black) Black (correct position), \(response.white) White (wrong position)\n")
                
                if response.black == 4 {
                    print("Congratulations! You've cracked the code!")
                    print("Total attempts: \(self?.gameState.attemptCount ?? 0)\n")
                    self?.gameState.reset()
                    completion(true)
                } else {
                    completion(false)
                }
                
            case .failure(let error):
                print("Error making guess: \(error.localizedDescription)")
                completion(false)
            }
            self?.semaphore.signal()
        }
        
        semaphore.wait()
    }
    
    func endCurrentGame() {
        guard let gameId = gameState.currentGameId else {
            return
        }
        
        apiClient.deleteGame(gameId: gameId) { [weak self] result in
            switch result {
            case .success:
                print("Game ended (Deleted).")
            case .failure(let error):
                print("Error ending game: \(error.localizedDescription)")
            }
            self?.semaphore.signal()
        }
        
        semaphore.wait()
        gameState.reset()
    }
}
