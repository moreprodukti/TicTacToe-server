//
//  GameRepositoryImpl.swift
//  TicTacToe
//
//  Created by Алиса on 19/02/26.
//

import Domain
import Foundation

public final class GameRepositoryImpl: GameRepository {
    private let storage: GameStorage
    private let mapper: GameMapper

    public init(storage: GameStorage = GameStorage(), mapper: GameMapper = GameMapper()) {
        self.storage = storage
        self.mapper = mapper
    }

    public func save(game: Game) async {
        let entity = mapper.toDataSource(from: game)
        storage.save(game: entity)
    }

    public func delete(id: UUID) async {
        storage.delete(by: id)
    }

    public func get(id: UUID) async -> Game? {
        guard let entity = storage.get(by: id) else { return nil }
        return mapper.toDomain(from: entity)
    }

    public func getAll() async -> [Game] {
        return storage.getAll().map { mapper.toDomain(from: $0) }
    }
}
