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
                HStack {
                    button("Peg Choice \(index+1)", systemImage: "minus.circle", color: .red) {
                        pegChoices.remove(at: index)
                    }
                    Spacer()
                    pegEditor(at: index)
                }
            }
            addPegMenu
        }
    }

    @ViewBuilder
    func pegEditor(at index: Int) -> some View {
        switch pegChoices[index] {
        case .color:
            ColorPicker (
                selection: Binding (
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
                supportsOpacity: false,
                label: { EmptyView() }
            )
            .labelsHidden()
        case .emoji:
            TextField (
                "Emoji",
                text: Binding (
                    get: {
                        if case .emoji(let emoji) = pegChoices[index] {
                            return emoji
                        }
                        return ""
                    },
                    set: { newValue in
                        let trimmed = String(newValue.prefix(1))
                        pegChoices[index] = .emoji(trimmed)
                    }
                )
            )
            .multilineTextAlignment(.trailing)
        case .missing:
            EmptyView()
        }
    }

    var addPegMenu: some View {
        Menu {
            Button("Color Peg", systemImage: "paintpalette") {
                withAnimation {
                    pegChoices.append(.color(.red))
                }
            }
            Button("Emoji Peg", systemImage: "face.smiling") {
                withAnimation {
                    pegChoices.append(.emoji("😀"))
                }
            }
        } label: {
            Label("Add Peg", systemImage: "plus.circle")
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
    @Previewable @State var pegChoices: [Peg] = [.color(.blue), .color(.green), .emoji("🔥")]
    PegChoicesChooser(pegChoices: $pegChoices)
        .onChange(of: pegChoices) {
            print("pegChoices = \(pegChoices)")
            
        }
}
