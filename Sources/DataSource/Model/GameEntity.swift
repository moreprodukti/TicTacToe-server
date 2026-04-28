//
//  GameEntity.swift
//  TicTacToe
//
//  Created by Алиса on 02/02/26.
//

import Foundation

public struct GameEntity: Codable, Sendable {
    public let id: UUID
    public let board: BoardEntity
    public let currentPlayer: Int

    public init(id: UUID, board: BoardEntity, currentPlayer: Int) {
        self.id = id
        self.board = board
        self.currentPlayer = currentPlayer
    }
}
