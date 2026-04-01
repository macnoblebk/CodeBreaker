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
            CodeView(code: game.masterCode)
                
            ScrollView {
                if !game.isOver {
                    CodeView(code: game.guess, selection: $selection){
                        guessButton
                    }
                    .animation(nil, value: game.attempts.count)
                }
                ForEach(game.attempts.indices.reversed(), id: \.self) { index in
                    CodeView(code: game.attempts[index]) {
                            if let matches = game.attempts[index].matches {
                                MatchMarkers(matches: matches)
                            }
                    }
                    .transition(
                        .attempt(game.isOver)
                    )
                }
            }
            if !game.isOver {
                PegChooser(choices: game.pegChoices, onChoose: changePegAtSelection)
                    .transition(.pegChooser) // TODO: Fix animation over Restart button
            }
            restartButton

        }
        .padding()
    }
    
    func changePegAtSelection(to peg: Peg) {
        game.setGuessPeg(peg, at: selection)
        selection = (selection + 1) % game.masterCode.pegs.count
    }

    var guessButton: some View {
        Button("Guess") {
            withAnimation(.guess) {
                game.attemptGuess()
                selection = 0
            }
        }
        .font(.system(size: GuessButton.maximumFontSize))
        .minimumScaleFactor(GuessButton.scaleFactor)
    }
    var restartButton: some View {
        Button("Restart Game") {
            withAnimation(.restart) {
                game.restart(theme: PegTheme.themes.randomElement()!, pegCount: Int.random(in: 3...6))
            }
        }
    }
    

    struct GuessButton {
        static let minimumFontSize: CGFloat = 8
        static let maximumFontSize: CGFloat = 80
        static let scaleFactor = minimumFontSize / maximumFontSize
    }
    
    
}

extension Animation {
    static let codeBreaker = Animation.easeInOut(duration: 3)
    static let guess = Animation.codeBreaker
    static let restart = Animation.codeBreaker
}

extension AnyTransition {
    static let pegChooser = AnyTransition.offset(x: 0, y: 200)
    static func attempt(_ isOver: Bool) -> AnyTransition {
        AnyTransition.asymmetric(
            insertion: isOver ? .opacity : .move(edge: .top),
            removal: .move(edge: .trailing)
        )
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
