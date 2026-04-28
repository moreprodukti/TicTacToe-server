//
//  GameMapper.swift
//  TicTacToe
//
//  Created by Алиса on 04/02/26.
//

import Domain
import Foundation

public final class GameMapper: Sendable {
    public func toDomain(from gameEntity: GameEntity) -> Game {
        let player: Player
        switch gameEntity.currentPlayer {
        case 1: player = .human
        case 2: player = .ai
        default: player = .human
        }

        return Game(id: gameEntity.id, board: Board(grid: gameEntity.board.grid), player: player)
    }

    public func toDataSource(from game: Game) -> GameEntity {
        let currentPlayer: Int
        switch game.currentPlayer {
        case .human: currentPlayer = 1
        case .ai: currentPlayer = 2
        }

        return GameEntity(id: game.id, board: BoardEntity(grid: game.board.grid), currentPlayer: currentPlayer)
    }

    public init() {}
}
