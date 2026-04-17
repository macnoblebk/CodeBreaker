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
    
    // MARK: Data In
    @Environment(\.sceneFrame) var sceneFrame
    
    // MARK: Data Shared With Me
    let game: CodeBreaker
    
    // MARK: Data Owned By Me
    @State private var selection: Int = 0
    @State private var restarting = false
    @State private var hideMostRecentMarkers = false
    

    // MARK: - Body
    // TODO: Fix PegChooser, Selection clipping mastercode and mastercode and selection code view        when number of pegs changes animations bugs,
    var body: some View {
        VStack {
            CodeView(code: game.masterCode)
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
                ForEach(game.attempts, id: \.pegs) { attempt in
                    CodeView(code: attempt) {
                        let showMarkers = !hideMostRecentMarkers || attempt.pegs != game.attempts.first?.pegs
                        if showMarkers, let matches = attempt.matches {
                                MatchMarkers(matches: matches)
                            }
                    }
                    .transition(
                        .attempt(game.isOver)
                    )
                }
            }
            GeometryReader { geometry in
                if !game.isOver {
                    PegChooser(choices: game.pegChoices, onChoose: changePegAtSelection)
                        .transition(.offset(x: 0, y: 200))
                }
            }
            .aspectRatio(CGFloat(game.pegChoices.count), contentMode: .fit)
            .frame(maxHeight: 100)

        }
        .highPriorityGesture(pegChoosingDial)
        .padding()
        .trackElapsedTime(in: game)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                restartButton
            }
            ToolbarItem{
                Button("Save", systemImage: "square.and.arrow.down") {
                    if let json = try? JSONEncoder().encode(game) {
                        let url = URL.documentsDirectory
                            .appendingPathComponent(game.name)
                            .appendingPathExtension("json")
                        try? json.write(to: url)
                    }
                }
            }
            ToolbarItem(placement: .primaryAction) {
                ElapsedTime(startTime: game.startTime, endTime: game.endTime, elapsedTime: game.elapsedTime)
                    .monospaced()
                    .foregroundStyle(.primary)
            }
        }
    }
    
    var pegChoosingDial: some Gesture {
        RotationGesture()
            .onChanged { value in
                let pegChoiceIndex = Int(abs(value.degrees) / 90) % game.pegChoices.count
                game.guess.pegs[selection] = game.pegChoices[pegChoiceIndex]
            }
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





#Preview(traits: .swiftData) {
    @Previewable @State var game = CodeBreaker(name: "Preview", pegCount: 6)
    NavigationStack {
        CodeBreakerView(game: game)
    }
    
}
