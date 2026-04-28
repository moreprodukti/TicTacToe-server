//
//  GameService.swift
//  TicTacToe
//
//  Created by Алиса on 21/01/26.
//

import Foundation

public protocol GameService: Sendable {
    func getNextMove(for game: Game) -> Game

    func validateBoard(board: Board, lastBoard: Board) -> Bool

    func checkGameEnd(grid: [[Int]]) -> GameResult

    func saveGame(_ game: Game) async

    func deleteGame(id: UUID) async

    func loadGame(id: UUID) async -> Game?

    func getAllGames() async -> [Game]
}
