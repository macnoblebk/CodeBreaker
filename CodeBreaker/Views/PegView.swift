//
//  PegView.swift
//  CodeBreaker
//
//  Created by Mac-Noble Brako-Kusi on 3/15/26.
//

/// Renders a single peg as a rounded rectangle. Color pegs are filled with their
/// color, emoji pegs display the emoji text over a clear background, and missing
/// pegs show a gray-bordered outline.

import SwiftUI

struct PegView: View {
    // MARK: Data In
    let peg: Peg
    
    // MARK: - Body
    
    let pegShape = RoundedRectangle(cornerRadius: 10)
    
    @ViewBuilder
    var pegContent: some View {
        if let color = Color(named: peg) {
            pegShape.foregroundStyle(color)
        } else if peg.isEmpty {
            pegShape.foregroundStyle(.clear)
        } else {
            pegShape.foregroundStyle(.clear)
                .overlay {
                    Text(peg)
                        .font(.system(size: 100))
                        .minimumScaleFactor(0.01)
                }
        }
    }
    
    var body: some View {
        pegContent
            .contentShape(pegShape)
            .aspectRatio(1, contentMode: .fit)
    }
}

#Preview {
    HStack {
        PegView(peg: "red")
        PegView(peg: "green")
        PegView(peg: "blue")
        PegView(peg: "💎")
        PegView(peg: "🥳")
        PegView(peg: "🔥")
    }
    .padding()
}
