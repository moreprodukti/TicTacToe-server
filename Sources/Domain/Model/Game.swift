//
//  Game.swift
//  TicTacToe
//
//  Created by Алиса on 21/01/26.
//

import Foundation

public struct Game {
    public let id: UUID
    public let board: Board
    public let currentPlayer: Player

    public init(id: UUID, board: Board, player: Player) {
        self.id = id
        self.board = board
        currentPlayer = player
    }
}
