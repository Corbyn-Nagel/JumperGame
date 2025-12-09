//
//  JumperModel.swift
//  JumperGame
//
//  Created by Corbyn Nagel on 12/8/25.
//

import Foundation

struct JumperModel {
    // Score
    private(set) var score: Int = 0
    private(set) var highScore: Int = 0
    
    // Boundaries
    let width: Int
    let height: Int

    // Game Over
    private(set) var isGameOver = false
    
    // Frog
    private(set) var frog: Frog
    
    // Lily Pads & Logs
    private(set) var lilyPadsAndLogs: JumperModel.Position
    
    init(score: Int, highScore: Int, width: Int, height: Int, isGameOver: Bool = false, frog: Frog, lilyPadsAndLogs: JumperModel.Position) {
        self.score = score
        self.highScore = highScore
        
        self.width = width
        self.height = height
        
        self.isGameOver = isGameOver
        
        self.frog = frog
        self.lilyPadsAndLogs = lilyPadsAndLogs
    }
    
    
    private func frogFallingOffScreen() -> Bool {
        frog.position.y < 0
    }

    mutating func move() {
        frog.move()
    }
}
