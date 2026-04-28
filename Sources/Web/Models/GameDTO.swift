//
//  GameDTO.swift
//  TicTacToe
//
//  Created by Алиса on 20/02/26.
//

import Domain
import Foundation
import Vapor

public struct GameResponseDTO: Content {
    public let id: UUID
    public let board: [[String]]
    public let currentPlayer: String
    public let winner: String?

    public init(from game: Game, winner: GameResult) {
        id = game.id

        board = game.board.grid.map { row in
            row.map { value in
                if value == 1 { return "X" }
                if value == 2 { return "O" }
                return " "
            }
        }

        currentPlayer = game.currentPlayer == .human ? "human" : "ai"
        switch winner {
        case .aiWon:
            self.winner = "AI won"
        case .humanWon:
            self.winner = "Human won"
        case .draw:
            self.winner = "Draw"
        case .ongoing:
            self.winner = nil
        }
    }
}

public struct GameMoveRequestDTO: Content {
    public let row: Int
    public let col: Int

    public init(row: Int, col: Int) {
        self.row = row
        self.col = col
    }
}
