//
//  ShapeType.swift
//  ShapeComposer
//
//  Created by Abdulaziz Albahar on 2/13/26.
//

import SwiftUI

enum ShapeType: String, CaseIterable, Identifiable {
    case circle, rectangle, roundedRectangle, triangle, star, heart

    var id: String { self.rawValue }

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

    var preview: AnyShape {
        switch self {
        case .circle:
            AnyShape(Circle())
        case .rectangle:
            AnyShape(Rectangle())
        case .roundedRectangle:
            AnyShape(RoundedRectangle(cornerRadius: 12))
        case .triangle:
            AnyShape(Triangle())
        case .star:
            AnyShape(Star())
        case .heart:
            AnyShape(Heart())
        }
    }
}
