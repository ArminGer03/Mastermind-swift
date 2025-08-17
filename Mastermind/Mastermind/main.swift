//
//  main.swift
//  Mastermind
//
//  Created by Armin on 8/16/25.
//

import Foundation

let gameController = GameController()

print("╔═══════════════════════════════╗")
print("║      MASTERMIND GAME          ║")
print("╚═══════════════════════════════╝")
print("\nWelcome to Mastermind!")
print("Try to guess the 4-digit code where each digit is between 1-6")
print("Type 'exit' at any time to quit\n")

func printMenu() {
    print("\n╔═══════════════════════════════╗")
    print("║         MAIN MENU             ║")
    print("╚═══════════════════════════════╝")
    print("1. new    - Start a new game")
    print("2. guess  - Make a guess")
    print("3. history - Show guess history")
    print("4. exit   - Exit the game")
    print("\nEnter command: ", terminator: "")
}

var isRunning = true

while isRunning {
    printMenu()
    
    if let input = readLine()?.lowercased().trimmingCharacters(in: .whitespacesAndNewlines) {
        switch input {
        case "exit", "4":
            gameController.endCurrentGame()
            isRunning = false
            print("\nThanks for playing Mastermind! Goodbye! 👋")
            
        case "new", "1":
            gameController.endCurrentGame()
            gameController.startNewGame()
            
        case "guess", "2":
            print("Enter your 4-digit guess (digits 1-6): ", terminator: "")
            if let guess = readLine()?.trimmingCharacters(in: .whitespacesAndNewlines) {
                if guess.lowercased() == "exit" {
                    gameController.endCurrentGame()
                    isRunning = false
                    print("\nThanks for playing Mastermind! Goodbye! 👋")
                } else {
                    gameController.makeGuess(guess)
                }
            }
            
        case "history", "3":
            gameController.showHistory()
            
        default:
            print("Unknown command. Please try again.")
        }
    }
}
