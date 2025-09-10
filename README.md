# Mastermind CLI (Swift)

A simple command-line implementation of the classic **Mastermind** game written in **Swift**, powered by a backend API.  
The game challenges players to guess a hidden 4-digit code, where each digit is between **1–6**. After each guess, the system provides feedback using **black** and **white** pegs:

- **Black (B):** Correct digit in the correct position  
- **White (W):** Correct digit in the wrong position  

---

## Features
- 🎮 Play Mastermind directly in your terminal.  
- 🌐 Uses the [Mastermind API](https://mastermind.darkube.app/docs/index.html) to manage game state.  
- ✅ Input validation (ensures guesses are 4 digits, each between 1–6).  
- ⚡ Real-time feedback after each guess (Black & White counts).  
- 🛑 Exit the game anytime by typing `exit`.  
- 🔄 Start and end multiple games within one session.  

---

## Project Structure
- **`main.swift`** → Entry point, displays the menu and handles navigation.  
- **`GameController.swift`** → Orchestrates gameplay loop, user input, and API interactions.  
- **`APIClient.swift`** → Handles network requests (`/game`, `/guess`, `/game/{id}`).  
- **`GameState.swift`** → Stores current game state (game ID, attempt count) and API response models.  
- **`Validator.swift`** → Ensures guesses follow the rules (4 digits, only numbers 1–6).  

---

## How to Play
1. Run the project in your terminal.  
2. From the main menu, type `new` (or `1`) to start a new game.  
3. Enter your 4-digit guesses. Example: `1234`  
   - You’ll receive feedback like:  
     ```
     Result: 2 Black, 1 White
     ```
4. Keep guessing until you crack the code (4 Blacks). 🎉  
5. Type `menu` to return to the main menu or `exit` to quit anytime.  

---

## Technical Details
- **Language:** Swift (Foundation, URLSession)  
- **API Endpoints Used:**
  - `POST /game` → Start new game  
  - `POST /guess` → Submit a guess  
  - `DELETE /game/{game_id}` → End a game  
- **Error Handling:** Covers network errors, decoding errors, invalid inputs, and server errors.  
