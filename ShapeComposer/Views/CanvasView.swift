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
            ForEach(canvasVM.shapes) { shape in
                ShapeItemView(shape: shape)
                    .gesture(
                        DragGesture(minimumDistance: 0.2, coordinateSpace: .named("CanvasView.whiteboard"))
                            .onChanged {
                                let pos = $0.location
                                canvasVM.updateShapePosition(id: shape.id, position: pos)
                            }
                    )
                    .position(shape.position)
            }
        }
        .frame(maxWidth: .infinity)
        .frame(height: 500)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .shadow(radius: 2)
        .padding(10)
        .coordinateSpace(.named("CanvasView.whiteboard"))

    }
}

#Preview {
    @Previewable @State var vm = CanvasViewModel()
    vm.addShape(type: .heart)
    vm.addShape(type: .rectangle)
    vm.updateShapePosition(id: vm.selectedShapeId!, position: .init(x: 100, y: 100))

    return CanvasView(canvasVM: vm)
}
