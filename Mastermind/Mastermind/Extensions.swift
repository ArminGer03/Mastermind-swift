//
//  Extensions.swift
//  Mastermind
//
//  Created by Armin on 8/17/25.
//

import Foundation

extension String {
    func colorized(_ color: String) -> String {
        switch color {
        case "green":
            return "\u{001B}[0;32m\(self)\u{001B}[0;0m"
        case "yellow":
            return "\u{001B}[0;33m\(self)\u{001B}[0;0m"
        case "red":
            return "\u{001B}[0;31m\(self)\u{001B}[0;0m"
        case "blue":
            return "\u{001B}[0;34m\(self)\u{001B}[0;0m"
        default:
            return self
        }
    }
}
