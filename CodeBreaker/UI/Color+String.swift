//
//  Color+String.swift
//  CodeBreaker
//
//  Created by Mac-Noble Brako-Kusi on 4/10/26.
//

import SwiftUI

extension Color {
    /// Maps a color name string (e.g. "red", "blue") to its SwiftUI Color.
    init?(named name: String) {
        switch name.lowercased() {
        case "red": self = .red
        case "orange": self = .orange
        case "yellow": self = .yellow
        case "green": self = .green
        case "mint": self = .mint
        case "teal": self = .teal
        case "cyan": self = .cyan
        case "blue": self = .blue
        case "indigo": self = .indigo
        case "purple": self = .purple
        case "pink": self = .pink
        case "brown": self = .brown
        default:
            if let hexColor = Color(hex: name) {
                self = hexColor
            } else {
                return nil
            }
        }
    }

    /// Creates a Color from a hex string like "#FF0000" or "FF0000".
    init?(hex: String) {
        var hex = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        if hex.hasPrefix("#") { hex.removeFirst() }
        guard hex.count == 6, let int = UInt64(hex, radix: 16) else { return nil }
        let r = Double((int >> 16) & 0xFF) / 255
        let g = Double((int >> 8) & 0xFF) / 255
        let b = Double(int & 0xFF) / 255
        self.init(red: r, green: g, blue: b)
    }

    /// Returns the color as a hex string like "#RRGGBB".
    var hex: String {
        let resolved = UIColor(self)
        var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        resolved.getRed(&r, green: &g, blue: &b, alpha: &a)
        return String(format: "#%02X%02X%02X", Int(r * 255), Int(g * 255), Int(b * 255))
    }
}
