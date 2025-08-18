//
//  main.swift
//  Mastermind
//
//  Created by Armin on 8/16/25.
//
//

import Foundation

let gameController = GameController()

print("================================")
print("      MASTERMIND GAME")
print("================================")
print("\nWelcome to Mastermind!")
print("Try to guess the 4-digit code where each digit is between 1-6")
print("Type 'exit' at any time to quit the application\n")

var isRunning = true

while isRunning {
    print("MAIN MENU")
    print("---------")
    print("1. new  - Start a new game")
    print("2. exit - Exit the application")
    print("\nEnter command: ", terminator: "")
    
    if let input = readLine()?.lowercased().trimmingCharacters(in: .whitespacesAndNewlines) {
        switch input {
        case "exit", "2":
            isRunning = false
            print("\nThanks for playing Mastermind! Goodbye!")
            
        case "new", "1":
            if gameController.startNewGame() {
                gameController.playGame()
            }
            
        default:
            print("Unknown command. Please try again.\n")
        }
    }
}
