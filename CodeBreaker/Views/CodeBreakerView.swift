//
//  CodeBreakerView.swift
//  CodeBreaker
//
//  Created by Mac-Noble Brako-Kusi on 3/2/26.
//

/// The main game screen. Displays the hidden master code at the top, the player's
/// current guess row with a guess button, a scrollable list of previous attempts
/// with match markers, a peg chooser along the bottom, and a restart button.

import SwiftUI

struct CodeBreakerView: View {
    // MARK: Data Owned By Me
    @State private var game: CodeBreaker = CodeBreaker(theme: PegTheme.themes.randomElement()!)
    @State private var selection: Int = 0

    // MARK: - Body
    var body: some View {
        VStack {
            Text(game.theme.name)
                .font(.title)
                .bold()
            viewForRowPegs(for: game.masterCode)
            ScrollView {
                if !game.isOver {
                    viewForRowPegs(for: game.guess)
                }
                ForEach(game.attempts.indices.reversed(), id: \.self) {
                    index in viewForRowPegs(for: game.attempts[index])
                }
            }
            PegChooser(choices: game.pegChoices) { peg in
                game.setGuessPeg(peg, at: selection)
                selection = (selection + 1) % game.masterCode.pegs.count
                
            }
            restartButton

        }
        .padding()
    }
    

    var guessButton: some View {
        Button("Guess") {
            withAnimation {
                game.attemptGuess()
                selection = 0
            }
        }
        .font(.system(size: GuessButton.maximumFontSize))
        .minimumScaleFactor(GuessButton.scaleFactor)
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
            CodeView(code: code, selection: $selection)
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
    
    struct GuessButton {
        static let minimumFontSize: CGFloat = 8
        static let maximumFontSize: CGFloat = 80
        static let scaleFactor = minimumFontSize / maximumFontSize
    }
    
    
}

extension Color {
    static func gray(_ brightness: CGFloat) -> Color {
        return Color(hue: 148/360, saturation: 0, brightness: brightness)
    }
}


#Preview {
    CodeBreakerView()
}
