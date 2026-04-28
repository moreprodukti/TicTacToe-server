//
//  BoardEntity.swift
//  TicTacToe
//
//  Created by Алиса on 02/02/26.
//

import Foundation

public struct BoardEntity: Codable, Sendable {
    let grid: [[Int]]
    public static let size = 3

    public init(grid: [[Int]]) {
        self.grid = grid
    }
}
