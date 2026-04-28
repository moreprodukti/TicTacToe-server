//
//  GameResult.swift
//  TicTacToe
//
//  Created by Алиса on 25/02/26.
//

import Foundation

public enum GameResult: Int {
    case ongoing = 0
    case humanWon = 1
    case aiWon = 2
    case draw = -1
}
