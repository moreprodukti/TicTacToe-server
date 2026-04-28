//
//  GameRepository.swift
//  TicTacToe
//
//  Created by Алиса on 19/02/26.
//

import Foundation

public protocol GameRepository: Sendable {
    func save(game: Game) async

    func delete(id: UUID) async

    func get(id: UUID) async -> Game?

    func getAll() async -> [Game]
}
