//
//  GameController.swift
//  TicTacToe
//
//  Created by Алиса on 21/02/26.
//

import Domain
import Foundation
import Vapor

public struct GameController: RouteCollection, Sendable {
    private let gameService: any GameService
    private let gameWebMapper: GameWebMapper

    public init(gameService: any GameService, gameWebMapper: GameWebMapper = GameWebMapper()) {
        self.gameService = gameService
        self.gameWebMapper = gameWebMapper
    }

    public func boot(routes: any RoutesBuilder) throws {
        routes.post("game", use: createGame)
        routes.post("game", ":gameId", use: makeMove)
        routes.get("games", use: getAllGames)
    }

    @Sendable
    public func getAllGames(req _: Request) async throws -> [GameResponseDTO] {
        let games = await gameService.getAllGames()
        return games.map { gameWebMapper.toResponse(from: $0, winner: .ongoing) }
    }

    public func createGame(req _: Request) async throws -> GameResponseDTO {
        let game = Game(id: UUID(), board: Board(), player: .human)
        await gameService.saveGame(game)
        return gameWebMapper.toResponse(from: game, winner: .ongoing)
    }

    public func makeMove(req: Request) async throws -> GameResponseDTO {
        guard let gameId = req.parameters.get("gameId", as: UUID.self) else {
            throw Abort(.badRequest, reason: "Invalid game ID")
        }

        guard let game = await gameService.loadGame(id: gameId) else {
            throw Abort(.notFound, reason: "Game not found")
        }

        let moveRequest = try req.content.decode(GameMoveRequestDTO.self)

        var (row, col) = (0, 0)

        do {
            (row, col) = try gameWebMapper.toDomain(from: moveRequest)
        } catch {
            throw Abort(.badRequest, reason: "Invalid coordinates")
        }
        
        var newGrid = game.board.grid
        newGrid[row][col] = 1

        let newGame = Game(id: gameId, board: Board(grid: newGrid), player: .ai)

        guard gameService.validateBoard(board: newGame.board, lastBoard: game.board) else {
            throw Abort(.badRequest, reason: "Invalid move")
        }

        let gameRes = gameService.checkGameEnd(grid: newGame.board.grid)
        var response = gameWebMapper.toResponse(from: newGame, winner: gameRes)

        switch gameRes {
        case .humanWon, .draw:
            await gameService.saveGame(newGame)
            response = gameWebMapper.toResponse(from: newGame, winner: gameRes)

        case .ongoing:
            let aiMove = gameService.getNextMove(for: newGame)
            let aiResult = gameService.checkGameEnd(grid: aiMove.board.grid)

            await gameService.saveGame(aiMove)
            response = gameWebMapper.toResponse(from: aiMove, winner: aiResult)

        case .aiWon:
            await gameService.saveGame(newGame)
            response = gameWebMapper.toResponse(from: newGame, winner: gameRes)
        }

        if response.winner != nil {
            await gameService.deleteGame(id: gameId)
        }

        return response
    }
}
