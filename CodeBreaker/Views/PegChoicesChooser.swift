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
        if Color(named: pegChoices[index]) != nil {
            ColorPicker(
                selection: Binding(
                    get: {
                        Color(named: pegChoices[index]) ?? .clear
                    },
                    set: { newColor in
                        pegChoices[index] = newColor.hex
                    }
                ),
                supportsOpacity: false,
                label: { EmptyView() }
            )
            .labelsHidden()
        } else if !pegChoices[index].isEmpty {
            TextField(
                "Emoji",
                text: Binding(
                    get: {
                        pegChoices[index]
                    },
                    set: { newValue in
                        pegChoices[index] = String(newValue.prefix(1))
                    }
                )
            )
            .multilineTextAlignment(.trailing)
        } else {
            EmptyView()
        }
    }

    var addPegMenu: some View {
        Menu {
            Button("Color Peg", systemImage: "paintpalette") {
                withAnimation {
                    pegChoices.append("red")
                }
            }
            Button("Emoji Peg", systemImage: "face.smiling") {
                withAnimation {
                    pegChoices.append("😀")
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
    @Previewable @State var pegChoices: [Peg] = ["blue", "green", "🔥"]
    PegChoicesChooser(pegChoices: $pegChoices)
        .onChange(of: pegChoices) {
            print("pegChoices = \(pegChoices)")
            
        }
}
