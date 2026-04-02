//
//  CodeView.swift
//  CodeBreaker
//
//  Created by Mac-Noble Brako-Kusi on 3/16/26.
//

/// Displays a horizontal row of pegs for a given `Code`. Highlights the currently
/// selected peg when the code is a guess, covers pegs with a gray overlay when
/// the code is hidden, and forwards tap gestures to update the selection.

import SwiftUI

struct CodeView<AncillaryView>: View where AncillaryView: View {
    // MARK: Data In
    let code: Code
    
    // MARK: Data Owned By Me
    @Binding var selection: Int
    
    @ViewBuilder let ancillaryView: () -> AncillaryView
    
    // MARK: Data Owned By Me
    @Namespace private var selectionNamespace
    
    init(
        code: Code,
        selection: Binding<Int> = .constant(-1),
        @ViewBuilder ancillaryView: @escaping () -> AncillaryView = {EmptyView()}
    ) {
        self.code = code
        self._selection = selection
        self.ancillaryView = ancillaryView
    }
    
    // MARK: - Body
    
    var body: some View {
        
        HStack {
            ForEach(code.pegs.indices, id: \.self) { index in
                PegView(peg: code.pegs[index])
                    .padding(Selection.border)
                    .background { selectionBackground(for: index) }
                    .overlay { hiddenOverlay }
                    .onTapGesture { selectPeg(at: index) }
            }
            Rectangle().foregroundStyle(Color.clear).aspectRatio(1, contentMode: .fit)
                .overlay {
                   ancillaryView()
            }
        }
        
       
    }
    
    // MARK: - Subviews
    
    @ViewBuilder
    private func selectionBackground(for index: Int) -> some View {
        Group {
            if selection == index, code.kind == .guess {
                Selection.shape
                    .foregroundStyle(Selection.color)
                    .matchedGeometryEffect(id: "selection", in: selectionNamespace)
            }
        }
        .animation(.selection, value: selection)
    }
    
    @ViewBuilder
    private var hiddenOverlay: some View {
        Selection.shape
            .foregroundStyle(code.isHidden ? Color.gray : .clear)
    }
    
    private func selectPeg(at index: Int) {
        if code.kind == .guess {
            selection = index
        }
    }
    

}

fileprivate struct Selection {
    static let border: CGFloat = 5
    static let cornerRadius: CGFloat = 10
    static let color: Color = Color.gray(0.85)
    static let shape = RoundedRectangle(cornerRadius: cornerRadius)
}

//#Preview {
//    CodeView()
//}
