//
//  ShapePickerView.swift
//  ShapeComposer
//
//  Created by Abdulaziz Albahar on 2/16/26.
//

import SwiftUI

struct ShapePickerView: View {
    @Environment(\.dismiss) var dismiss
    @Bindable var canvasVM: CanvasViewModel

    let shapeTypes: [ShapeType] = ShapeType.allCases

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 100))], spacing: 20) {
                    ForEach(shapeTypes, id: \.id) { type in
                        ShapeTypeCard(type: type) {
                            canvasVM.addShape(type: type)
                            dismiss()
                        }
                        .foregroundStyle(.primary)
                    }
                }
                .padding()
            }
            .navigationTitle("Choose Shape")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(role: .cancel) {
                        dismiss()
                    }
                }
            }
        }
    }
}

struct ShapeTypeCard: View {
    let type: ShapeType
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack {
                type.preview
                    .aspectRatio(1.0, contentMode: .fit)
                    .padding(20)
                    .opacity(1.0)

                Text(type.displayName)
                    .foregroundStyle(.primary)
                    .font(.caption)
                    .fontWeight(.medium)
            }
        }
    }

    func shape<Content: View>() -> some View {
        AnyShape(type.preview)
    }
}

#Preview {
    @Previewable @State var canvasVM: CanvasViewModel = .init()
    return ShapePickerView(canvasVM: canvasVM)
}
