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

import Foundation
import SwiftData

typealias Peg = String

struct PegTheme: Codable {
    let name: String
    let pegs: [Peg]
    
    static let themes: [PegTheme] = [
        // Color themes
        PegTheme(name: "Warm", pegs: ["brown", "orange", "red", "pink", "yellow", "purple"]),
        PegTheme(name: "Cool", pegs: ["blue", "cyan", "teal", "mint", "indigo", "purple"]),
        PegTheme(name: "Earth Tones", pegs: ["brown", "green", "orange", "yellow", "mint", "teal"]),
        PegTheme(name: "Rainbow", pegs: ["red", "orange", "yellow", "green", "blue", "purple"]),

        // Emoji themes
        PegTheme(name: "Faces", pegs: ["😀", "😎", "🥳", "😡", "🤯", "🥶"]),
        PegTheme(name: "Elements", pegs: ["🔥", "💧", "🌿", "⚡", "🌙", "💎"]),
        PegTheme(name: "Vehicles", pegs: ["🚗", "✈️", "🚀", "🚂", "🛥️", "🚁"]),
        PegTheme(name: "Animals", pegs: ["🐶", "🐱", "🦊", "🐻", "🐸", "🦁"]),
        PegTheme(name: "Fruits", pegs: ["🍎", "🍊", "🍋", "🍇", "🫐", "🍉"]),
    ]
}

@Model final class CodeBreaker {
    var name: String
    @Relationship(deleteRule: .cascade) var masterCode: Code
    @Relationship(deleteRule: .cascade) var guess: Code
    @Relationship(deleteRule: .cascade, inverse: \Code.game) var _attempts: [Code] = []
    var theme: PegTheme
    var pegChoices: [Peg]
    var pegCount: Int
    @Transient var startTime: Date?
    var endTime: Date?
    var elapsedTime: TimeInterval = 0
    var lastAttemptDate: Date? = Date.now
    var isOver: Bool
    
    var attempts: [Code] {
        get { _attempts.sorted {$0.createdAt > $1.createdAt} }
        set { _attempts = newValue}
    }
    
    init(name: String = "Code Breaker", theme: PegTheme = PegTheme.themes.randomElement()!, pegCount: Int = 4) {
        self.name = theme.name
        self.theme = theme
        self.pegChoices = theme.pegs
        self.pegCount = pegCount
        self.startTime = Date.now
        self.isOver = false
        masterCode = Code(kind: .master(isHidden: true), pegCount: pegCount)
        guess = Code(kind: .guess, pegCount: pegCount)
        masterCode.randomize(from: pegChoices)
    }
    
    func startTimer() {
        if startTime == nil, !isOver {
            startTime = .now
            elapsedTime += 0.000001
        }
    }
    
    func updateElapsedTime() {
        pauseTimer()
        startTimer()
    }
    
    func pauseTimer() {
        if let startTime {
            elapsedTime += Date.now.timeIntervalSince(startTime)
        }
        startTime = nil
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
        isOver = false
    }
    

     func attemptGuess() {
        guard !guess.pegs.contains(Code.missingPeg) else { return }
        guard !attempts.contains(where: {$0.pegs == guess.pegs}) else { return }
        
         let attempt = Code(
            kind: .attempt(guess.match(against: masterCode)),
            pegCount: guess.pegs.count
         )
        attempt.pegs = guess.pegs
        attempts.insert(attempt, at: 0)
        lastAttemptDate = .now
        guess.reset()
         
        if attempts.first?.pegs == masterCode.pegs {
            masterCode.kind = .master(isHidden: false)
            endTime = .now
            pauseTimer()
            isOver = true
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
            guess.pegs[index] = pegChoices.first ?? Code.missingPeg
        }
    }
    
}

