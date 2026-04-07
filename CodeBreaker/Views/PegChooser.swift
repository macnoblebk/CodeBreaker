//
//  PegChooser.swift
//  CodeBreaker
//
//  Created by Mac-Noble Brako-Kusi on 3/16/26.
//

/// A horizontal bar of tappable pegs that lets the player pick which peg to place
/// in the currently selected slot of their guess. Calls `onChoose` with the
/// selected peg.

import SwiftUI

struct PegChooser: View {
    // MARK: Data In
    let choices: [Peg]
    
    // MARK: Data Out Function
    var onChoose: ((Peg) -> Void)?
    
    // MARK: - Body
    var body: some View {
        HStack {
            ForEach(choices, id: \.self) { peg in
                Button {
                    onChoose?(peg)
                } label: {
                     PegView(peg: peg)
                }
            }
        }
    }
}

#Preview {
    PegChooser(choices: PegTheme.themes.last!.pegs, onChoose: nil).padding()
}
