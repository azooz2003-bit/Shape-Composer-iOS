//
//  ComposableShape.swift
//  ShapeComposer
//
//  Created by Abdulaziz Albahar on 2/12/26.
//

import SwiftUI

struct ComposableShape: Identifiable, Equatable {
    let id = UUID()
    var type: ShapeType
    var position: CGPoint
    var size: CGSize
    var color: Color
    var rotation: Angle
    var opacity: Double

    init(type: ShapeType, position: CGPoint, size: CGSize = CGSize(width: 80, height: 80), color: Color = .blue, rotation: Angle = .zero, opacity: Double = 1.0) {
        self.type = type
        self.position = position
        self.size = size
        self.color = color
        self.rotation = rotation
        self.opacity = opacity
    }

}
