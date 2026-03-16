//
//  CodeBreakerView.swift
//  CodeBreaker
//
//  Created by Mac-Noble Brako-Kusi on 3/2/26.
//

import SwiftUI

struct CodeBreakerView: View {
    // MARK: Data Owned By Me
    @State var game: CodeBreaker = CodeBreaker(pegChoices: [
        .color(.brown), .color(.orange), .color(.red), .color(.green),
    ])

    var body: some View {
        VStack {
            viewForRowPegs(for: game.masterCode)
            ScrollView {
                viewForRowPegs(for: game.guess)
                ForEach(game.attempts.indices.reversed(), id: \.self) {
                    index in viewForRowPegs(for: game.attempts[index])
                }
            }
            restartButton

        }
        .padding()
    }

    var guessButton: some View {
        Button("Guess") {
            withAnimation {
                game.attemptGuess()
            }
        }
        .font(.system(size: 80))
        .minimumScaleFactor(0.1)
    }
    
    var restartButton: some View {
        Button("Restart Game") {
            let colorChoices: [Peg] = [.color(.brown), .color(.orange), .color(.red), .color(.green), .color(.blue), .color(.purple)]
            let emojiChoices: [Peg] = [.emoji("🔥"), .emoji("💧"), .emoji("🌿"), .emoji("⚡"), .emoji("🌙"), .emoji("💎")]
            let choices = Bool.random() ? colorChoices : emojiChoices
            withAnimation {
                game = CodeBreaker(pegChoices: choices, pegCount: Int.random(in: 3...6))
            }
        }
    }
    


    func viewForRowPegs(for code: Code) -> some View {
        HStack {
            ForEach(code.pegs.indices, id: \.self) { index in
                PegView(peg: code.pegs[index])
                    .onTapGesture {
                        if code.kind == .guess {
                            game.changeGuessPegs(at: index)
                        }
                    }
            }
            Rectangle().foregroundStyle(Color.clear).aspectRatio(1, contentMode: .fit)
                .overlay {
                    if let matches = code.matches {
                        MatchMarkers(matches: matches)
                    } else {
                        if code.kind == .guess {
                            guessButton
                        }
                    }
            }
        }
    }
}

#Preview {
    CodeBreakerView()
}
