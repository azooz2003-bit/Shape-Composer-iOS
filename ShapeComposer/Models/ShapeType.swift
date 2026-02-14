//
//  ShapeType.swift
//  ShapeComposer
//
//  Created by Abdulaziz Albahar on 2/13/26.
//

import SwiftUI

enum ShapeType: String, CaseIterable {
    case circle, rectangle, roundedRectangle, triangle, star, heart

    var displayName: String {
        switch self {
        case .circle:
            "Circle"
        case .rectangle:
            "Rectangle"
        case .roundedRectangle:
            "Rounded"
        case .triangle:
            "Triangle"
        case .star:
            "Star"
        case .heart:
            "Heart"
        }
    }

    var preview: any Shape {
        switch self {
        case .circle:
            Circle()
        case .rectangle:
            Rectangle()
        case .roundedRectangle:
            RoundedRectangle(cornerRadius: 12)
        case .triangle:
            Triangle()
        case .star:
            Star()
        case .heart:
            Heart()
        }
    }
}
