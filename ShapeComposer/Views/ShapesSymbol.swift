//
//  ShapesSymbol.swift
//  ShapeComposer
//
//  Created by Abdulaziz Albahar on 2/20/26.
//

import SwiftUI

struct ShapesSymbol: View {
    var body: some View {
        GeometryReader { proxy in
            let size = proxy.size
            let shapeWidth = size.width / 2.0
            ZStack {
                image(for: "circle.fill", width: shapeWidth)
                    .foregroundStyle(.red)
                    .offset(
                        x: proxy.frame(in: .local).midX / 2.0,
                        y: proxy.frame(in: .local).midX / 4.0
                    )
                image(for: "square.fill", width: shapeWidth)
                    .foregroundStyle(.yellow)
                    .offset(
                        x: proxy.frame(in: .local).minX,
                        y: proxy.frame(in: .local).maxY / 3.0
                    )

                image(for: "triangle.fill", width: shapeWidth)
                    .foregroundStyle(.blue)
                    .offset(
                        x: proxy.frame(in: .local).maxX / 2,
                        y: proxy.frame(in: .local).maxY / 2.5
                    )
            }
        }
        .aspectRatio(1.0, contentMode: .fit)
    }

    @ViewBuilder
    func image(for symbolName: String, width: CGFloat) -> some View {
        Image(systemName: symbolName)
            .resizable()
            .frame(width: width)
            .aspectRatio(1.0, contentMode: .fit)
    }
}

#Preview {
    ShapesSymbol()
        .border(.cyan, width: 2)
        .frame(width: 30)
        .border(.green, width: 2)
}
