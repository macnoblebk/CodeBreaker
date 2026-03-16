//
//  CodeBreakerView.swift
//  CodeBreaker
//
//  Created by Mac-Noble Brako-Kusi on 3/2/26.
//

import SwiftUI

struct CodeBreakerView: View {
    // MARK: Data Owned By Me
    @State var game: CodeBreaker = CodeBreaker(theme: PegTheme.themes.randomElement()!)

    var body: some View {
        VStack {
            Text(game.theme.name)
                .font(.title)
                .bold()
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
            let theme = PegTheme.themes.randomElement()!
            withAnimation {
                game = CodeBreaker(theme: theme, pegCount: Int.random(in: 3...6))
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
