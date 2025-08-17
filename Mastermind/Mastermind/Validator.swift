//
//  Validator.swift
//  Mastermind
//
//  Created by Armin on 8/17/25.
//

import Foundation

class Validator {
    static func validateGuess(_ guess: String) -> (isValid: Bool, message: String) {
        // Check if it's exactly 4 digits
        guard guess.count == 4 else {
            return (false, "Guess must be exactly 4 digits long")
        }
        
        // Check if all characters are digits
        guard guess.allSatisfy({ $0.isNumber }) else {
            return (false, "Guess must contain only numbers")
        }
        
        // Check if all digits are between 1-6
        for char in guess {
            guard let digit = Int(String(char)), digit >= 1 && digit <= 6 else {
                return (false, "Each digit must be between 1 and 6")
            }
        }
        
        return (true, "Valid")
    }
}

