//
//  ContainerProvider.swift
//  TicTacToe
//
//  Created by Алиса on 25/02/26.
//

import DataSource
import Domain
import Foundation
import Swinject
import Web

public final class ContainerProvider {
    public let container: Container

    public init() {
        container = Container()
        registerDependencies()
    }

    private func registerDependencies() {
        container.register(GameStorage.self) { _ in GameStorage() }.inObjectScope(.container)

        container.register((any GameRepository).self) { resolver in
            let storage = resolver.resolve(GameStorage.self)!
            return GameRepositoryImpl(storage: storage)
        }

        container.register((any GameService).self) { resolver in
            let repository = resolver.resolve((any GameRepository).self)!
            return GameServiceImpl(repository: repository)
        }

        container.register(GameController.self) { resolver in
            let service = resolver.resolve((any GameService).self)!
            return GameController(gameService: service)
        }
    }
}
