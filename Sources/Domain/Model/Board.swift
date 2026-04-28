//
//  Board.swift
//  TicTacToe
//
//  Created by Алиса on 21/01/26.
//

import Foundation

public struct Board {
    public let grid: [[Int]]

    public init() {
        grid = Array(repeating: Array(repeating: 0, count: 3), count: 3)
    }

    public init(grid: [[Int]]) {
        self.grid = grid
    }
}
