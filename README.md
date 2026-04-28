# TicTacToe 🎮

A server-side Swift application built with [Vapor](https://vapor.codes) — a web framework for Swift.  
This project implements a classic **Tic-Tac-Toe** game where a human player plays against an AI using the **Minimax algorithm**.

---

## 🚀 Getting Started

### 1️⃣ Create a new game

```bash
curl -X POST http://localhost:8080/game
```

**Response example:**

```json
{
  "id": "506B5C5A-3F10-4ED3-BEB9-5A57E758D5D9",
  "board": [[" ", " ", " "], [" ", " ", " "], [" ", " ", " "]],
  "currentPlayer": "human"
}
```
### 2️⃣ Make a move

Use the received `id` and specify the cell coordinates (`row` and `col`, both ranging from **0** to **2**).

```bash
curl -X POST http://localhost:8080/game/506B5C5A-3F10-4ED3-BEB9-5A57E758D5D9 \
  -H "Content-Type: application/json" \
  -d '{"row": 1, "col": 1}'
```

**Response example:**

```json
{
  "currentPlayer": "human",
  "id": "506B5C5A-3F10-4ED3-BEB9-5A57E758D5D9",
  "board": [[" ", " ", " "], [" ", "X", " "], [" ", " ", "O"]]
}
```

### 3️⃣ View all active games

```bash
curl http://localhost:8080/games
```

**Response example:**

```json
[
  {
    "currentPlayer": "ai",
    "id": "506B5C5A-3F10-4ED3-BEB9-5A57E758D5D9",
    "board": [["X", " ", "O"], [" ", "X", " "], ["O", " ", " "]]
  }
]
```
---

### 🧠 Game Rules

- You play as **X**, the AI plays as **O**

- You always make the first move

- The game ends when:

  - One player gets **three in a row** (horizontally, vertically, or diagonally)

  - The board is full (**draw**)

- When the game ends, it is automatically **removed from the server**

### 🛠️ Architecture

The project follows **Clean Architecture** principles with separate layers:

- **Domain** – business logic and game rules (Minimax algorithm)

- **DataSource** – data storage and repositories

- **Web** – HTTP controllers, DTOs, and mappers

- **DI** – dependency injection using **Swinject**

### 📄 License

This project is created for educational purposes
