//
//  GameServiceImpl.swift
//  TicTacToe
//
//  Created by Алиса on 21/01/26.
//

import Foundation

public final class GameServiceImpl: GameService {
    private let repository: any GameRepository

    public init(repository: any GameRepository) {
        self.repository = repository
    }

    public func getNextMove(for game: Game) -> Game {
        var move = (0, 0)

        var bestScore = Int.min
        var board: [[Int]] = game.board.grid
        for row in 0 ..< 3 {
            for col in 0 ..< 3 {
                board[row][col] = game.board.grid[row][col]
            }
        }

        for row in 0 ..< 3 {
            for col in 0 ..< 3 {
                if board[row][col] == 0 {
                    board[row][col] = 2
                    let score = minimax(grid: board, depth: 0, isMaximazing: false)
                    board[row][col] = 0
                    if score > bestScore {
                        bestScore = score
                        move = (row, col)
                    }
                }
            }
        }

        var newGrid = game.board.grid
        newGrid[move.0][move.1] = 2

        let newBoard = Board(grid: newGrid)

        return Game(id: game.id, board: newBoard, player: .human)
    }

    public func validateBoard(board: Board, lastBoard: Board) -> Bool {
        var changes = 0
        var place = (0, 0)
        for row in 0 ..< 3 {
            for col in 0 ..< 3 {
                if board.grid[row][col] != lastBoard.grid[row][col] {
                    changes += 1
                    place = (row, col)
                }
                if changes > 1 {
                    return false
                }
            }
        }
        if lastBoard.grid[place.0][place.1] == 0 && board.grid[place.0][place.1] != 0 {
            return true
        } else {
            return false
        }
    }

    public func checkGameEnd(grid: [[Int]]) -> GameResult {
        for row in 0 ..< 3 {
            if grid[row][0] != 0 &&
                grid[row][0] == grid[row][1] &&
                grid[row][1] == grid[row][2]
            {
                return grid[row][0] == 1 ? .humanWon : .aiWon
            }
        }

        for col in 0 ..< 3 {
            if grid[0][col] != 0 &&
                grid[0][col] == grid[1][col] &&
                grid[1][col] == grid[2][col]
            {
                return grid[0][col] == 1 ? .humanWon : .aiWon
            }
        }

        if grid[0][0] != 0 && grid[0][0] == grid[1][1] && grid[1][1] == grid[2][2] {
            return grid[0][0] == 1 ? .humanWon : .aiWon
        }

        if grid[0][2] != 0 && grid[0][2] == grid[1][1] && grid[1][1] == grid[2][0] {
            return grid[0][2] == 1 ? .humanWon : .aiWon
        }

        for i in 0 ..< 3 {
            for j in 0 ..< 3 {
                if grid[i][j] == 0 {
                    return .ongoing
                }
            }
        }

        return .draw
    }

    public func saveGame(_ game: Game) async {
        await repository.save(game: game)
    }

    public func deleteGame(id: UUID) async {
        await repository.delete(id: id)
    }

    public func loadGame(id: UUID) async -> Game? {
        return await repository.get(id: id)
    }

    public func getAllGames() async -> [Game] {
        return await repository.getAll()
    }

    private func minimax(grid: [[Int]], depth: Int, isMaximazing: Bool) -> Int {
        let isWin = checkGameEnd(grid: grid)
        if isWin != .ongoing {
            if isWin == .aiWon {
                return 100
            } else if isWin == .humanWon {
                return -100
            } else if isWin == .ongoing {
                return 0
            }
        }

        var bestScore = 0

        if isMaximazing {
            bestScore = Int.min

            for row in 0 ..< 3 {
                for col in 0 ..< 3 {
                    if grid[row][col] == 0 {
                        var newBoard = grid
                        newBoard[row][col] = 2
                        let score = minimax(grid: newBoard, depth: depth + 1, isMaximazing: false)
                        bestScore = max(score, bestScore)
                    }
                }
            }

        } else {
            bestScore = Int.max

            for row in 0 ..< 3 {
                for col in 0 ..< 3 {
                    if grid[row][col] == 0 {
                        var newBoard = grid
                        newBoard[row][col] = 1
                        let score = minimax(grid: newBoard, depth: depth + 1, isMaximazing: true)
                        bestScore = min(score, bestScore)
                    }
                }
            }
        }

        return bestScore
    }
}
