//
//  CanvasViewModel.swift
//  ShapeComposer
//
//  Created by Abdulaziz Albahar on 2/13/26.
//

import SwiftUI

@Observable
class CanvasViewModel {
    var shapes: [ComposableShape] = []
    var selectedShapeId: UUID?

    func addShape(type: ShapeType) {
        let newShape = ComposableShape(
            type: type,
            position: CGPoint(x: 300, y: 300),
            color: randomColor()
        )
        shapes.append(newShape)
        selectedShapeId = newShape.id
    }

    func randomColor() -> Color {
        Color(red: .random(in: 0...1), green: .random(in: 0...1), blue: .random(in: 0...1))
    }

    func updateShapePosition(id: UUID, position: CGPoint) {
        guard let i = shapes.firstIndex (where: { $0.id == id }) else { return }
        selectShape(id: id)
        shapes[i].position = position
    }

    func updateSelectedShapeColor(_ color: Color) {
        guard let i = shapes.firstIndex(where: { $0.id == selectedShapeId }) else {
            return
        }
        shapes[i].color = color
    }

    func selectShape(id: UUID) {
        guard selectedShapeId != id else { return }
        selectedShapeId = id
    }

    func clearCanvas() {
        shapes.removeAll()
        selectedShapeId = nil
    }

    func color(for shape: ComposableShape) -> Color? {
        shapes.first { $0 == shape }?.color
    }
}
