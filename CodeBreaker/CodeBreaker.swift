//
//  CodeBreaker.swift
//  CodeBreaker
//
//  Created by Mac-Noble Brako-Kusi on 3/2/26.
//

import SwiftUI

typealias Peg = Color

struct CodeBreaker {
    var masterCode: Code
    var guess: Code
    var attempts: [Code] = []
    let pegChoices: [Peg]
    let pegCount: Int
    
    init(pegChoices: [Peg] = [.red, .orange, .blue, .yellow, .green, .purple], pegCount: Int = 4) {
        self.pegChoices = pegChoices
        self.pegCount = pegCount
        masterCode = Code(kind: .master, pegCount: pegCount)
        guess = Code(kind: .guess, pegCount: pegCount)
        masterCode.randomize(from: pegChoices)
        print(masterCode)
    }
    
    mutating func attemptGuess() {
        guard !guess.pegs.contains(Code.missingPeg) else { return }
        
        guard !attempts.contains(where: {$0.pegs == guess.pegs}) else { return }
        
        var attempt = guess
        attempt.kind = .attempt(guess.match(against: masterCode))
        attempts.append(attempt)
        guess.reset()
    }
    
    mutating func changeGuessPegs(at index: Int) {
        let existingPeg = guess.pegs[index]
        if let indexOfExistingPegInPegChoices = pegChoices.firstIndex(of: existingPeg) {
            let newPeg = pegChoices[(indexOfExistingPegInPegChoices + 1) % pegChoices.count]
            guess.pegs[index] = newPeg
        } else {
            guess.pegs[index] = pegChoices.first ?? Code.missingPeg
        }
    }
}



