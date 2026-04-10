//
//  CodeBreaker.swift
//  CodeBreaker
//
//  Created by Mac-Noble Brako-Kusi on 3/2/26.
//

/// Defines the core game model for CodeBreaker. Contains the `Peg` and `PegTheme`
/// types that describe the pieces and visual themes, along with the `CodeBreaker`
/// struct that manages the master code, current guess, past attempts, and
/// game-over logic.

import SwiftUI

enum Peg: Hashable {
    case color(Color)
    case emoji(String)
    case missing
}

struct PegTheme {
    let name: String
    let pegs: [Peg]
    
    static let themes: [PegTheme] = [
        // Color themes
        PegTheme(name: "Warm", pegs: [.color(.brown), .color(.orange), .color(.red), .color(.pink), .color(.yellow), .color(.purple)]),
        PegTheme(name: "Cool", pegs: [.color(.blue), .color(.cyan), .color(.teal), .color(.mint), .color(.indigo), .color(.purple)]),
        PegTheme(name: "Earth Tones", pegs: [.color(.brown), .color(.green), .color(.orange), .color(.yellow), .color(.mint), .color(.teal)]),
        PegTheme(name: "Rainbow", pegs: [.color(.red), .color(.orange), .color(.yellow), .color(.green), .color(.blue), .color(.purple)]),
        
        // Emoji themes
        PegTheme(name: "Faces", pegs: [.emoji("😀"), .emoji("😎"), .emoji("🥳"), .emoji("😡"), .emoji("🤯"), .emoji("🥶")]),
        PegTheme(name: "Elements", pegs: [.emoji("🔥"), .emoji("💧"), .emoji("🌿"), .emoji("⚡"), .emoji("🌙"), .emoji("💎")]),
        PegTheme(name: "Vehicles", pegs: [.emoji("🚗"), .emoji("✈️"), .emoji("🚀"), .emoji("🚂"), .emoji("🛥️"), .emoji("🚁")]),
        PegTheme(name: "Animals", pegs: [.emoji("🐶"), .emoji("🐱"), .emoji("🦊"), .emoji("🐻"), .emoji("🐸"), .emoji("🦁")]),
        PegTheme(name: "Fruits", pegs: [.emoji("🍎"), .emoji("🍊"), .emoji("🍋"), .emoji("🍇"), .emoji("🫐"), .emoji("🍉")]),
    ]
}

@Observable class CodeBreaker {
    var name: String
    var masterCode: Code
    var guess: Code
    var attempts: [Code] = []
    var theme: PegTheme
    var pegChoices: [Peg]
    var pegCount: Int
    var startTime: Date?
    var endTime: Date?
    var elapsedTime: TimeInterval = 0
    
    init(name: String = "Code Breaker", theme: PegTheme = PegTheme.themes.randomElement()!, pegCount: Int = 4) {
        self.name = theme.name
        self.theme = theme
        self.pegChoices = theme.pegs
        self.pegCount = pegCount
        self.startTime = Date.now
        masterCode = Code(kind: .master(isHidden: true), pegCount: pegCount)
        guess = Code(kind: .guess, pegCount: pegCount)
        masterCode.randomize(from: pegChoices)
    }
    
    func startTimer() {
        if startTime == nil, !isOver {
            startTime = .now
        }
    }
    
    func pauseTimer() {
        if let startTime {
            elapsedTime += Date.now.timeIntervalSince(startTime)
        }
        startTime = nil
    }
    var isOver: Bool {
        attempts.first?.pegs == masterCode.pegs
    }
    
     func restart(theme: PegTheme = PegTheme.themes.randomElement()!, pegCount: Int =  .random(in: 3...6)) {
        attempts.removeAll()
        self.theme = theme
        self.pegChoices = theme.pegs
        self.pegCount = pegCount
        startTime = .now
        endTime = nil
        masterCode = Code(kind: .master(isHidden: true), pegCount: pegCount)
        guess = Code(kind: .guess, pegCount: pegCount)
        masterCode.randomize(from: pegChoices)
        elapsedTime = 0
    }
    

     func attemptGuess() {
        guard !guess.pegs.contains(.missing) else { return }
        guard !attempts.contains(where: {$0.pegs == guess.pegs}) else { return }
        
        var attempt = guess
        attempt.kind = .attempt(guess.match(against: masterCode))
        attempts.insert(attempt, at: 0)
        guess.reset()
        
        if isOver {
            masterCode.kind = .master(isHidden: false)
            endTime = .now
            pauseTimer()
        }
    }
    
     func setGuessPeg(_ peg: Peg, at index: Int) {
        guard index >= 0 && index < pegChoices.count else { return }
        guess.pegs[index] = peg
    }
    
     func changeGuessPegs(at index: Int) {
        let existingPeg = guess.pegs[index]
        if let indexOfExistingPegInPegChoices = pegChoices.firstIndex(of: existingPeg) {
            let newPeg = pegChoices[(indexOfExistingPegInPegChoices + 1) % pegChoices.count]
            guess.pegs[index] = newPeg
        } else {
            guess.pegs[index] = pegChoices.first ?? .missing
        }
    }
    
}

extension CodeBreaker: Identifiable, Hashable, Equatable {
    static func == (lhs: CodeBreaker, rhs: CodeBreaker) -> Bool {
        return lhs.id == rhs.id
    }
    
    func hash (into hasher: inout Hasher) {
        hasher.combine(id)
    }
}



