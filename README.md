# Blackjack Console App (Ruby)

A simple, console-based **Blackjack** game implemented in pure Ruby programming language.

---

## 📖 Game Rules

This implementation follows the **standard Blackjack rules** as outlined by Bicycle® Cards:  
👉 [How to Play Blackjack – Bicycle Cards](https://bicyclecards.com/how-to-play/blackjack/)

### Core Rules Implemented
- Each player is dealt **two cards**, dealer shows one.
- Player can **Hit** (take a card) or **Stand** (end turn).
- Dealer must **hit until reaching 17** or higher.
- Aces count as **1 or 11**, whichever is more advantageous.
- Winning conditions:
  - Closest to 21 without going over.
  - Dealer busts (> 21).
  - Tie results in a push (draw).

Additional features like **splitting, betting, and multiplayer** are not required but can be added.

---

## 🛠️ Requirements

- [Ruby 3.x](https://www.ruby-lang.org/en/downloads/)  
- [Bundler](https://bundler.io/)  

This project has been tested with **Ruby 3.2.9** on Windows 11.

---

## 🚀 Setup & Run

Clone or download the project:

```bash
git clone https://github.com/danielkim35112/blackjack_console_app.git
cd blackjack_console_app
ruby main.rb
