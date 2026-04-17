//
//  CodeBreaker+Codable.swift
//  CodeBreaker
//
//  Created by Mac-Noble Brako-Kusi on 4/17/26.
//

import Foundation

extension CodeBreaker: Codable {
    enum CodingKeys: String, CodingKey {
        case name, masterCode, guess, attempts, theme, pegChoices, pegCount, endTime, elapsedTime, lastAttemptDate, isOver
    }

    convenience init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let theme = try container.decode(PegTheme.self, forKey: .theme)
        let pegCount = try container.decode(Int.self, forKey: .pegCount)
        self.init(theme: theme, pegCount: pegCount)
        self.name = try container.decode(String.self, forKey: .name)
        self.masterCode = try container.decode(Code.self, forKey: .masterCode)
        self.guess = try container.decode(Code.self, forKey: .guess)
        self._attempts = try container.decode([Code].self, forKey: .attempts)
        self.pegChoices = try container.decode([Peg].self, forKey: .pegChoices)
        self.endTime = try container.decodeIfPresent(Date.self, forKey: .endTime)
        self.elapsedTime = try container.decode(TimeInterval.self, forKey: .elapsedTime)
        self.lastAttemptDate = try container.decodeIfPresent(Date.self, forKey: .lastAttemptDate)
        self.isOver = try container.decode(Bool.self, forKey: .isOver)
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(masterCode, forKey: .masterCode)
        try container.encode(guess, forKey: .guess)
        try container.encode(_attempts, forKey: .attempts)
        try container.encode(theme, forKey: .theme)
        try container.encode(pegChoices, forKey: .pegChoices)
        try container.encode(pegCount, forKey: .pegCount)
        try container.encodeIfPresent(endTime, forKey: .endTime)
        try container.encode(elapsedTime, forKey: .elapsedTime)
        try container.encodeIfPresent(lastAttemptDate, forKey: .lastAttemptDate)
        try container.encode(isOver, forKey: .isOver)
    }
}

extension Code: Codable {
    enum CodingKeys: String, CodingKey {
        case kind, pegs, createdAt
    }

    convenience init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let kindString = try container.decode(String.self, forKey: .kind)
        let pegs = try container.decode([Peg].self, forKey: .pegs)
        self.init(kind: Kind(from: kindString), pegCount: pegs.count)
        self.pegs = pegs
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(_kind, forKey: .kind)
        try container.encode(pegs, forKey: .pegs)
        try container.encode(createdAt, forKey: .createdAt)
    }
}
