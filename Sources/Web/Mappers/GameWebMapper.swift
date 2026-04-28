//
//  GameWebMapper.swift
//  TicTacToe
//
//  Created by Алиса on 20/02/26.
//

import Domain
import Foundation

public final class GameWebMapper: Sendable {
    public init() {}

    public func toResponse(from game: Game, winner: GameResult) -> GameResponseDTO {
        return GameResponseDTO(from: game, winner: winner)
    }

    public func toDomain(from request: GameMoveRequestDTO) throws -> (Int, Int) {
        guard request.row >= 0, request.row < 3,
              request.col >= 0, request.col < 3
        else {
            throw ValidationErrors.invalidCordinates
        }

        return (request.row, request.col)
    }
}
