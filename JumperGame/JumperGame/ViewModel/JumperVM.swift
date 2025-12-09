//
//  JumperVM.swift
//  JumperGame
//
//  Created by Corbyn Nagel on 12/8/25.
//

import SwiftUI
import Observation

@Observable
class JumperVM {
    private var game: JumperModel
    
    // Width & Height
    var gameWidth: Int { game.width }
    var gameHeight: Int { game.height }
    
    // Scoring & Game Over
    var score: Int { game.score }
    var highScore: Int { game.highScore }
    var isGameOver: Bool { game.isGameOver }
    
    // Frame Rate
    private(set) var frameRate: Float = 25
    private var updater: CADisplayLink
    
    init() {
        game = JumperModel(width: 20, height: 40)
    }
}
