//
//  PegView.swift
//  CodeBreaker
//
//  Created by Mac-Noble Brako-Kusi on 3/15/26.
//

import SwiftUI

struct PegView: View {
    // MARK: Data In
    let peg: Peg
    
    // MARK: - Body
    
    let pegShape = RoundedRectangle(cornerRadius: 10)
    
    @ViewBuilder
    var pegContent: some View {
        switch peg {
        case .color(let color):
            pegShape.foregroundStyle(color)
        case .emoji(let emoji):
            pegShape.foregroundStyle(.clear)
                .overlay {
                    Text(emoji)
                        .font(.system(size: 100))
                        .minimumScaleFactor(0.01)
                }
        case .missing:
            pegShape.foregroundStyle(.clear)
                .overlay {
                    pegShape.strokeBorder(Color.gray, lineWidth: 3)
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
        PegView(peg: .color(.red))
        PegView(peg: .emoji("🔥"))
        PegView(peg: .missing)
    }
    .padding()
}
