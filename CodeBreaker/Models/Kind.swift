//
//  Kind.swift
//  CodeBreaker
//
//  Created by Mac-Noble Brako-Kusi on 4/10/26.
//

import Foundation

enum Kind : Equatable, CustomStringConvertible {
    case master(isHidden: Bool)
    case guess
    case attempt([Match])
    case unknown

    var description: String {
        switch self {
        case .master(let isHidden):
            return "master:\(isHidden)"
        case .guess:
            return "guess"
        case .attempt(let matches):
            let matchString = matches.map(\.rawValue).joined(separator: ",")
            return "attempt:\(matchString)"
        case .unknown:
            return "unknown"
        }
    }

    init(from string: String) {
        if string == "guess" {
            self = .guess
        } else if string.hasPrefix("master:") {
            let isHidden = String(string.dropFirst("master:".count)) == "true"
            self = .master(isHidden: isHidden)
        } else if string.hasPrefix("attempt:") {
            let matchString = String(string.dropFirst("attempt:".count))
            let matches = matchString.split(separator: ",").compactMap { Match(rawValue: String($0)) }
            self = .attempt(matches)
        } else {
            self = .unknown
        }
    }
}
