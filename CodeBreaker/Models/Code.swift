//
//  Code.swift
//  CodeBreaker
//
//  Created by Mac-Noble Brako-Kusi on 3/13/26.
//

/// A sequence of pegs that represents either the secret master code, the player's
/// current guess, or a previously submitted attempt. Provides helpers to randomize,
/// reset, and match against another code.

import SwiftUI

struct Code: Hashable {
    var kind: Kind
    var pegs: [Peg]
    
    init(kind: Kind, pegCount: Int = 4) {
        self.kind = kind
        self.pegs = Array(repeating: Code.missingPeg, count: pegCount)
    }
    
    static let missingPeg: Peg = .missing
    
    enum Kind : Hashable, Equatable {
        case master(isHidden: Bool)
        case guess
        case attempt([Match])
        case unknown
    }
    
    mutating func randomize(from pegChoices: [Peg]) {
        for index in pegs.indices {
            pegs[index] = pegChoices.randomElement() ?? Code.missingPeg
        }
        print(self)
    }
    
    mutating func reset() {
        pegs = Array(repeating: Code.missingPeg, count: pegs.count)
    }
    
    var isHidden: Bool {
        switch kind {
        case .master(let isHidden) : return isHidden
        default: return false
        }
    }
    
    var matches: [Match]? {
        switch kind {
        case .attempt(let matches): return matches
        default : return nil
        }
    }
    
    func match(against otherCode: Code) -> [Match] {
        var pegsToMatch = otherCode.pegs
        
        let exactMatchesReveresed = pegs.indices.reversed().map { index in
            if pegsToMatch.count > index, pegsToMatch[index] == pegs[index] {
                pegsToMatch.remove(at: index)
                return Match.exact
            } else {
                return .nomatch
            }
        }
        
        let exactMatches = Array(exactMatchesReveresed.reversed())
        
        return pegs.indices.map { index in
            if exactMatches[index] != .exact, let matchIndex = pegsToMatch.firstIndex(of: pegs[index]) {
                pegsToMatch.remove(at: matchIndex)
                return .inexact
            } else {
                return exactMatches[index]
            }
            
        }
        
    }
}
