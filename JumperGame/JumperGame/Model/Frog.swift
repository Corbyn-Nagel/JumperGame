//
//  Frog.swift
//  JumperGame
//
//  Created by Luke Sampson on 12/8/25.
//

// Frog
// - Position of the frog

struct Frog {
    
    // Position of the Frog
    var position: JumperModel.Position
    
    // Moving the Frog
    private var direction: Frog.Direction
    
    mutating func move() {
        var move = switch direction {
            case .left: JumperModel.Position(x: position.x - 1, y: position.y)
            case .right: JumperModel.Position(x: position.x + 1, y: position.y)
        }
    }
}
