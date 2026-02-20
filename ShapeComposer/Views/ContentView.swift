//
//  ContentView.swift
//  ShapeComposer
//
//  Created by Abdulaziz Albahar on 2/12/26.
//

import SwiftUI

struct ContentView: View {
    @State var canvasVM = CanvasViewModel()
    @State var selectedShapeColorSelection: ComposableShape?
    @State var showShapePicker = false

    var body: some View {
        CanvasView(canvasVM: canvasVM)
            .toolbar {
                ToolbarItemGroup(placement: .bottomBar) {
                    bottomToolbar()
                }
            }
            .sheet(isPresented: $showShapePicker) {
                ShapePickerView(canvasVM: canvasVM)
                    .presentationDetents([.medium])
            }
            .sheet(item: $selectedShapeColorSelection) {
                ColorPickerView(canvasVM: canvasVM, selectedColor: $0.color)
                    .presentationDetents([.medium])
            }
    }

    @ViewBuilder
    func bottomToolbar() -> some View {
        canvasTools()

        Spacer()

        Button("", systemImage: "square.and.arrow.down.fill") {

        }
        .tint(.blue)
    }

    @ViewBuilder
    func canvasTools() -> some View {
        Button {
            showShapePicker = true
        } label: {
            ShapesSymbol()
                .frame(width: 30, height: 30)
        }

        Button("", systemImage: "paintpalette.fill") {
            selectedShapeColorSelection = canvasVM.shapes.first(where: { $0.id == canvasVM.selectedShapeId })
        }
        .disabled(canvasVM.selectedShapeId == nil)

        Button("", systemImage: "trash.fill") {
            canvasVM.clearCanvas()
        }
        .tint(.red)
        .disabled(canvasVM.shapes.isEmpty)
    }
}

#Preview {
    ContentView()
}
