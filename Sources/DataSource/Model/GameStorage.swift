//
//  GameStorage.swift
//  TicTacToe
//
//  Created by Алиса on 02/02/26.
//

import Dispatch
import Foundation

public final class GameStorage {
    private var games: [UUID: GameEntity] = [:]

    private let concurrentQueue = DispatchQueue(
        label: "com.tictactoe.gamestorage.queue",
        attributes: .concurrent
    )

    public init() {}

    public func save(game: GameEntity) {
        concurrentQueue.async(flags: .barrier) {
            self.games[game.id] = game
        }
    }

    public func delete(by id: UUID) {
        concurrentQueue.async(flags: .barrier) {
            self.games.removeValue(forKey: id)
        }
    }

    public func get(by id: UUID) -> GameEntity? {
        var result: GameEntity?

        concurrentQueue.sync {
            result = games[id]
        }
        return result
    }

    public func getAll() -> [GameEntity] {
        var entities: [GameEntity] = Array()

        concurrentQueue.sync {
            entities = Array(games.values)
        }
        return entities
    }
}

extension GameStorage: @unchecked Sendable {}
