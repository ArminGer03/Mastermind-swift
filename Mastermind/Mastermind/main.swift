//
//  main.swift
//  Mastermind
//
//  Created by Armin on 8/16/25.
//

import Foundation

print("Welcome to Mastermind!")
print("Try to guess the 4-digit code (digits 1-6)")
print("Type 'exit' at any time to quit\n")

var isRunning = true

while isRunning {
    print("Enter command (new/guess/exit): ", terminator: "")
    
    if let input = readLine()?.lowercased().trimmingCharacters(in: .whitespacesAndNewlines) {
        switch input {
        case "exit":
            isRunning = false
            print("Thanks for playing!")
        case "new":
            print("Starting new game...")
        case "guess":
            print("Make a guess...")
        default:
            print("Unknown command. Try 'new', 'guess', or 'exit'")
        }
    }
}
