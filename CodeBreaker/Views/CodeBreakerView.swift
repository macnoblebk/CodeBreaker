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
    @State private var restarting = false
    @State private var hideMostRecentMarkers = false

    // MARK: - Body
    // TODO: Fix PegChooser, Selection clipping mastercode and mastercode and selection code view        when number of pegs changes animations bugs,
    var body: some View {
        VStack {
            Text(game.theme.name)
                .font(.title)
                .bold()
            CodeView(code: game.masterCode) {
                ElapsedTime(startTime: game.startTime, endTime: game.endTime)
                    .monospaced()
                    .lineLimit(1)
            }
                .transaction { transaction in
                    if game.masterCode.isHidden {
                        transaction.animation = nil
                    }
                }
                
            ScrollView {
                if !game.isOver { // For animation
                    CodeView(code: game.guess, selection: $selection){
                        guessButton
                    }
                    .animation(nil, value: game.attempts.count)
                    .opacity(restarting ? 0 : 1)
                }
                ForEach(game.attempts.indices.reversed(), id: \.self) { index in
                    CodeView(code: game.attempts[index]) {
                        let showMarkers = !hideMostRecentMarkers || index != game.attempts.count - 1
                            if showMarkers, let matches = game.attempts[index].matches {
                                MatchMarkers(matches: matches)
                            }
                    }
                    .transition(
                        .attempt(game.isOver)
                    )
                }
            }
            VStack {
                if !game.isOver {
                    PegChooser(choices: game.pegChoices, onChoose: changePegAtSelection)
                        .transition(.pegChooser)
                }
            }
            .clipped()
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
                hideMostRecentMarkers =  true
            } completion: {
                withAnimation(.guess) {
                    hideMostRecentMarkers = false
                }
            }
        }
        .font(.system(size: GuessButton.maximumFontSize))
        .minimumScaleFactor(GuessButton.scaleFactor)
    }
    
    var restartButton: some View {
        Button("Restart Game", systemImage: "arrow.circlepath") {
            withAnimation(.restart) {
                restarting = game.isOver
                selection = 0
                game.restart()
                
            } completion: {
                withAnimation(.restart) {
                    restarting = false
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



#Preview {
    CodeBreakerView()
}
