//
//  ShapeItemView.swift
//  ShapeComposer
//
//  Created by Abdulaziz Albahar on 2/13/26.
//

import SwiftUI

struct ShapeItemView: View {
    let shape: ComposableShape

    var body: some View {
        Group {
            AnyShape(shape.type.preview)
                .fill(shape.color)
                .frame(width: shape.size.width, height: shape.size.height)
                .rotationEffect(shape.rotation)
                .opacity(shape.opacity)
        }
    }
}

#Preview {
    ShapeItemView(shape: .init(type: .star, position: CGPoint(x: 20, y: 20)))
}
