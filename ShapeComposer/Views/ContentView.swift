//
//  ContentView.swift
//  ShapeComposer
//
//  Created by Abdulaziz Albahar on 2/12/26.
//

import SwiftUI

typealias SaveError = CanvasViewModel.SaveError

struct ContentView: View {
    @State var canvasVM = CanvasViewModel()
    @State var selectedShapeColorSelection: ComposableShape?
    @State var showShapePicker = false
    @State var saveError: SaveError?

    var hasSaveError: Binding<Bool> {
        Binding(get: {
            saveError != nil
        }, set: { hasSaveError in
            if !hasSaveError {
                saveError = nil
            }
        })
    }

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
            .alert(isPresented: hasSaveError, error: saveError) {
                Button(role: .cancel) {}
            }
    }

    @ViewBuilder
    func bottomToolbar() -> some View {
        canvasTools()

        Spacer()

        Button("", systemImage: "square.and.arrow.down.fill") {
            saveToPhotos()
        }
        .tint(.blue)
        .disabled(canvasVM.shapes.isEmpty)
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

    private func saveToPhotos() {
        Task {
            do {
                try await canvasVM.saveToPhotos()
            } catch let error as SaveError {
                saveError = error
            }
        }
    }
}

#Preview {
    ContentView()
}
