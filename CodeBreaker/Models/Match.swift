//
//  Match.swift
//  CodeBreaker
//
//  Created by Mac-Noble Brako-Kusi on 3/2/26.
//

/// Represents the result of comparing a single peg in a guess against the master code.
/// - `exact`: correct peg in the correct position.
/// - `inexact`: correct peg but in the wrong position.
/// - `nomatch`: peg does not appear in the remaining unmatched positions.

import Foundation

enum Match {
    case nomatch
    case exact
    case inexact
}
