//
//  CanavsView.swift
//  ShapeComposer
//
//  Created by Abdulaziz Albahar on 2/13/26.
//

import SwiftUI

struct CanvasView: View {
    let canvasVM: CanvasViewModel

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 12)
                .fill(.white)

            if canvasVM.shapes.isEmpty {
                ContentUnavailableView("Tap + to add shapes", systemImage: "square.on.circle")
                    .foregroundStyle(.secondary)
            } else {
                ForEach(canvasVM.shapes) { shape in
                    ShapeItemView(shape: shape)
                        .selected(canvasVM.selectedShapeId == shape.id)
                        .simultaneousGesture(
                            DragGesture(minimumDistance: 0.001, coordinateSpace: .named("CanvasView.whiteboard"))
                                .onChanged {
                                    canvasVM.updateShapePosition(id: shape.id, position: $0.location)
                                }
                        )
                        .simultaneousGesture(
                            TapGesture()
                                .onEnded {
                                    canvasVM.selectShape(id: shape.id)
                                }
                        )
                        .position(shape.position)
                }
            }
        }
        .frame(maxWidth: .infinity)
        .frame(height: 500)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .onTapGesture {
            canvasVM.selectedShapeId = nil
        }
        .shadow(radius: 2)
        .padding(10)
        .coordinateSpace(.named("CanvasView.whiteboard"))

    }
}

extension View {
    @ViewBuilder
    func selected(_ isSelected: Bool) -> some View {
        self.body
            .overlay {
                if isSelected {
                    Rectangle()
                        .fill(Color.clear)
                        .stroke(.blue, style: .init(lineWidth: 2, dash: [5, 5]))
                }
            }
    }
}

#Preview {
    @Previewable @State var vm = CanvasViewModel()
    vm.addShape(type: .heart)
    vm.addShape(type: .rectangle)
    vm.updateShapePosition(id: vm.selectedShapeId!, position: .init(x: 100, y: 100))

    return CanvasView(canvasVM: vm)
}
