//
//  ColorPickerView.swift
//  ShapeComposer
//
//  Created by Abdulaziz Albahar on 2/16/26.
//

import SwiftUI

struct ColorPickerView: View {
    @Environment(\.dismiss) var dismiss
    @State var canvasVM: CanvasViewModel
    @State var selectedColor: Color

    let colorPresets: [Color] = [
        .red, .orange, .yellow, .green, .blue, .purple, .pink, .brown, .gray, .black, .white, .cyan, .mint, .indigo
    ]

    var body: some View {
        NavigationStack {
            VStack {
                ScrollView {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 60), spacing: 16)], spacing: 16) {
                        ForEach(colorPresets, id: \.description) { color in
                            Button {
                                selectedColor = color
                            } label: {
                                Circle()
                                    .fill(color)
                                    .aspectRatio(1.0, contentMode: .fit)
                                    .shadow(radius: 1.5)
                                    .overlay {
                                        if selectedColor == color {
                                            Circle()
                                                .stroke(.primary, lineWidth: 2.5)
                                        }
                                    }
                            }
                        }
                        .padding(.top)
                    }
                    .padding(.horizontal, 18)
                }
            }
            .navigationTitle("Choose Color")
            .navigationBarTitleDisplayMode(.inline)
            .scrollEdgeEffectStyle(.soft, for: .vertical)
            .toolbar {
                ToolbarItem(placement: .bottomBar) {
                    ColorPicker("Custom Color", selection: $selectedColor)
                        .padding(.horizontal)
                }

                ToolbarItem(placement: .cancellationAction) {
                    Button(role: .cancel) {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button(role: .confirm) {
                        canvasVM.updateSelectedShapeColor(selectedColor)
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    @Previewable @State var canvasVM: CanvasViewModel = .init()
    ColorPickerView(canvasVM: canvasVM, selectedColor: .red)
}
