//
//  PegChoicesChooser.swift
//  CodeBreaker
//
//  Created by Mac-Noble Brako-Kusi on 4/8/26.
//

import SwiftUI

struct PegChoicesChooser: View {
    // MARK: Data Shared With Me
    @Binding var pegChoices: [Peg]
    
    var body: some View {
        List {
            ForEach(pegChoices.indices, id: \.self) { index in
                ColorPicker(
                    selection: Binding(
                        get: {
                            if case .color(let color) = pegChoices[index] {
                                return color
                            }
                            return .clear
                        },
                        set: { newColor in
                            pegChoices[index] = .color(newColor)
                        }
                    ),
                    supportsOpacity: false
                ) {
                    button("Peg Choice \(index+1)", systemImage: "minus.circle", color: .red) {
                        pegChoices.remove(at: index)
                    }
                }
                
            }
            button("Add Peg", systemImage: "plus.circle") {
                pegChoices.append(.color(.red))
            }
        }
    }
    
    func button(_ title: String,
                systemImage: String,
                color: Color? = nil,
                action: @escaping () -> Void
    ) -> some View {
        HStack{
            Button {
                withAnimation{
                    action()
                }
            } label: {
                Image(systemName: systemImage).tint(color)
            }
            Text(title)
        }
    }
    
}

#Preview {
    @Previewable @State var pegChoices: [Peg] = [.color(.blue), .color(.green)]
    PegChoicesChooser(pegChoices: $pegChoices)
        .onChange(of: pegChoices) {
            print("pegChoices = \(pegChoices)")
            
        }
}
